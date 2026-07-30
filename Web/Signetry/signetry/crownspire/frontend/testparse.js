const parse = require('html-react-parser').default;
const ReactDOMServer = require('react-dom/server');
const tests = [
  '<svg><animate onbegin="alert(1)" begin="0s"></animate></svg>',
  '<svg><animate onbegin="alert(1)" begin="0s"/></svg>',
  '<svg><animate xlink:href="#x" onbegin="alert(1)"/></svg>',
  '<math><mstyle onload="alert(1)">x</mstyle></math>',
  '<a href="javascript:alert(1)" autofocus>click</a>',
  '<input onfocus="alert(1)" autofocus>',
  '<button autofocus onclick="alert(1)">x</button>',
  '<x-i tabindex="0" autofocus onfocus="alert(1)"></x-i>',
  '<x-img src="x" onerror="alert(1)"></x-img>',
  '<x-video src="x" onerror="alert(1)" autoplay></x-video>',
  '<x-audio src="x" onerror="alert(1)" autoplay></x-audio>',
  '<x-details open ontoggle="alert(1)">x</x-details>',
  '<x-marquee onstart="alert(1)">x</x-marquee>',
  '<x-object data="x" onload="alert(1)"></x-object>',
  '<x-embed src="x" onload="alert(1)"></x-embed>',
];
for (const t of tests) {
  try { console.log(t, '=>', ReactDOMServer.renderToStaticMarkup(parse(t))); } catch(e){ console.log(t, 'err', e.message); }
}
