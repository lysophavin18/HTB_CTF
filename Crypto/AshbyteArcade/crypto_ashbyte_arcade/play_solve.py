#!/usr/bin/env python3
"""
Ashbyte Arcade — Solve by playing the game via browser automation.

The game variables can be modified in the browser console.
We set the winning state, trigger a death, and submit the death save.
"""

import time
import requests
from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.common.keys import Keys
from selenium.webdriver.support.ui import WebDriverWait
from selenium.webdriver.support import expected_conditions as EC

TARGET = "http://154.57.164.78:30758"

def main():
    print("[*] Ashbyte Arcade — Browser Automation Solver")
    print(f"[*] Target: {TARGET}")
    
    options = webdriver.ChromeOptions()
    options.add_argument("--headless=new")
    options.add_argument("--no-sandbox")
    options.add_argument("--disable-dev-shm-usage")
    options.add_argument("--window-size=800,600")
    
    driver = webdriver.Chrome(options=options)
    
    try:
        # Step 1: Load the game
        print("[*] Loading game page...")
        driver.get(TARGET)
        time.sleep(2)
        
        # Step 2: Click "Insert Coin"
        print("[*] Clicking 'Insert Coin'...")
        start_btn = driver.find_element(By.ID, "startBtn")
        start_btn.click()
        time.sleep(1)
        
        # Get the session ID from the page (it's stored in game.js as sessionId variable)
        # We need to extract it from the JavaScript context
        sid = driver.execute_script("return sessionId;")
        print(f"[+] Session ID: {sid}")
        
        # Step 3: Modify game variables to winning state via JavaScript
        print("[*] Setting winning state variables...")
        driver.execute_script("""
            sector = 9;
            score = 10000000;
            runeA = 0xC3;
            runeB = 0x7A;
            runeC = 0xB0;
            player.hp = 5;
            player.x = 18 * 34;
            player.y = 13 * 34;
            deaths = 0;
        """)
        print("[+] Game variables set to winning state!")
        
        # Step 4: Trigger a death by moving the player into a sentry
        # The sentry spawning logic: sentries spawn at random edges and move toward the player
        # We need to move the player to the path of a sentry
        
        # Try sending 'w' key to move up - sentries might be coming from the edges
        print("[*] Triggering death by player movement...")
        
        # Method: Move player to corner where sentries spawn, then wait
        # Actually, let's just inject a death directly by calling the deathSave function
        # But deathSave needs to be triggered by collision (invulnerable must be 0)
        
        # Let's try to set invulnerable to 0 and move into a corner
        driver.execute_script("invulnerable = 0;")
        
        # Move the player entity near a sentry (or spawn one)
        # The sentries are in the 'sentries' array
        # Let's spawn a sentry right on top of the player
        driver.execute_script("""
            // Clear invulnerability
            invulnerable = 0;
            deathInFlight = false;
            
            // Add a sentry at player's position
            sentries.push({
                x: player.x,
                y: player.y,
                dx: 0,
                dy: 0,
                size: 20,
                wobble: 0
            });
            
            // Force collision check
            // The game checks collision in update() which runs every frame
            // We need to wait for the next frame
        """)
        
        # Wait for the death save to trigger (deathSave function)
        print("[*] Waiting for death save...")
        time.sleep(3)
        
        # Check if death save was created
        tape_value = driver.execute_script("return document.getElementById('lastTape').value;")
        print(f"[*] Tape value: '{tape_value[:60] if tape_value else 'empty'}'")
        
        if tape_value and len(tape_value) > 10:
            # We have a death save! Submit it to /api/load
            print(f"[+] Got death save ciphertext: {tape_value[:64]}...")
            
            # Submit via API
            r = requests.post(f"{TARGET}/api/load", json={
                "session_id": sid,
                "ciphertext": tape_value.strip().replace(' ', '')
            })
            data = r.json()
            print(f"[*] Load response: {data}")
            
            if data.get("win"):
                print(f"\n[+] FLAG: {data.get('flag')}")
                return data.get('flag')
            elif data.get("ok"):
                print("[*] State is valid but not winning. Retrying...")
            else:
                print(f"[-] Load failed: {data.get('error')}")
        else:
            print("[-] No death save created. Trying alternative approach...")
            
            # Alternative: inject a death directly
            print("[*] Injecting death via JavaScript...")
            
            # Build the state manually in JS and trigger deathSave
            driver.execute_script("""
                // Override the buildState function to return winning state
                const originalBuildState = window.buildState;
                window.buildState = function() {
                    const s = new Uint8Array(16);
                    s[0] = 0x4E;
                    s[1] = 5;
                    s[2] = 9;  // WIN_SECTOR
                    s[3] = 18;  // WIN_X
                    s[4] = 13;  // WIN_Y
                    // SCORE = 10,000,000
                    const score = 10000000;
                    s[5] = score & 255;
                    s[6] = (score >> 8) & 255;
                    s[7] = (score >> 16) & 255;
                    // WIN_RUNES
                    s[8] = 0xC3;
                    s[9] = 0x7A;
                    s[10] = 0xB0;
                    s[11] = 0xAE;  // 0xA7 ^ 0xC3 ^ 0x7A ^ 0xB0
                    // TRACK SEAL
                    s[12] = (s[2] * 19 + s[3] * 7 + s[4] * 13 + s[5]) & 255;
                    s[13] = 0;  // deaths
                    // FLAGS SEAL
                    s[14] = (s[1] + s[2] + s[3] + s[4] + s[12]) & 255;
                    // LRC
                    let lrc = 0;
                    for (let i = 0; i < 15; i++) lrc ^= s[i];
                    s[15] = lrc;
                    return s;
                };
            """)
            
            # Now trigger deathSave
            driver.execute_script("""
                invulnerable = 0;
                deathInFlight = false;
                running = true;
                deathSave();
            """)
            
            time.sleep(3)
            
            tape_value = driver.execute_script("return document.getElementById('lastTape').value;")
            print(f"[*] Tape value after injection: '{tape_value[:60] if tape_value else 'empty'}'")
            
            if tape_value and len(tape_value) > 10:
                r = requests.post(f"{TARGET}/api/load", json={
                    "session_id": sid,
                    "ciphertext": tape_value.strip().replace(' ', '')
                })
                data = r.json()
                print(f"[*] Load response: {data}")
                
                if data.get("win"):
                    print(f"\n[+] FLAG: {data.get('flag')}")
                    return data.get('flag')
        
        if not tape_value:
            print("[-] Still no death save. Let me try clicking 'Load Tape' directly with a modified approach...")
            
            # Last resort: manually create the death save by calling the API
            # The death save creates an encrypted state. We can't encrypt without the key.
            # But the GAME can encrypt it for us if we trigger deathSave!
            
            # Let's try yet again - the deathSave function needs:
            # 1. running = true
            # 2. invulnerable = 0
            # 3. deathInFlight = false
            # 4. Then call deathSave()
            
            # But deathSave also checks invulnerable > 0 at the start
            # Let me check the code...
            # Actually deathSave checks:
            # if (!running || invulnerable > 0 || deathInFlight) return;
            
            driver.execute_script("""
                running = true;
                invulnerable = 0;
                deathInFlight = false;
                lives = 10;
                sessionId = arguments[0];
                
                // Call deathSave directly
                deathSave();
            """, sid)
            
            time.sleep(2)
            
            tape_value = driver.execute_script("return document.getElementById('lastTape').value;")
            print(f"[*] Tape: '{tape_value[:80] if tape_value else 'empty'}'")
            
            if tape_value and len(tape_value) > 10:
                r = requests.post(f"{TARGET}/api/load", json={
                    "session_id": sid,
                    "ciphertext": tape_value.strip().replace(' ', '')
                })
                data = r.json()
                print(f"[*] Load: {data}")
                if data.get("win"):
                    print(f"\n[+] FLAG: {data.get('flag')}")
                    return data.get('flag')
    
    finally:
        driver.quit()
    
    print("[-] Failed to get flag")
    return None

if __name__ == "__main__":
    main()
