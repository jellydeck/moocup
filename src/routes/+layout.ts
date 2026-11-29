import { goto } from '$app/navigation';
import { resolve } from '$app/paths';
import { browser } from '$app/env';

///////////////////////////////
export const prerender = true;
//////////////////////////////

export const load = ({ url }) => {
	if (browser && url.pathname !== resolve('/')) {
		goto(resolve('/'), { replace: true });
	}
};
