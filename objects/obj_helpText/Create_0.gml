labels = [];

add_label = function(_text, _x, _y, _h, _v, _w, _alt = "") {
	array_push(labels, {text: _text, alt: _alt, x: _x, y: _y, h: _h, v: _v, w: _w});
};