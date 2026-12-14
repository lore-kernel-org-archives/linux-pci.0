Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273908;
	b=D5up3/Bh2WZfE1cQiV99blg/JbzWcnEhF1JucdrGiBcvyT7uXmWy24BvKWwffDWFlCFG
	 pjtS4l5vU+jXSUcpKMAu6cT03d2fuuXm1w6R7wIM/PEMXrFokL6F52ORou71EBFyKLRYr
	 F59/cXaeHn1lqkSFn0ubddg6XJzGPCHBsG1ZPleRHqjEVBqC40xjZjl63qmGbnfv3FusD
	 SFYN/LcipfQYwbVdx0bMtQOaKWgMzsTEXtufJrkVpOqToBFAGRdMYqy7l5nhNDdy5AB5b
	 492cGthcglAqJ3GBhNLyL65T0Bix6t/ejDblRkT2V7ZUYmdpqQFd1fUH001PMEskMaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273908;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XIxpyqg+esoyMBDudV5WEKA/4yRI6cL4wOPjtj37z/w=;
	b=N2kv9VhuWWzrYQ8MSpPMKNlzVrI6ROgKavrfDMvvDT+Jw9uxfuUq/Uz6DdezmCFnWuKO
	 AGFN/COPumHhdAnMtzcihz6Z4FiJjBJcYBV1sZcMoX+JWBdQZRg2+KIEhTlDL4EA+afAH
	 S/t5gEenJjpTl0NJXaznkAM+m/Ud3ABPLz2+M61LzHxciRSwThc3zc7doUlZ5Nv24ENGn
	 vosCL1fxsZ8iE/ZJ6ENu3hAme+bZcX9X9Ai9y0Oc0RfJUXo2F8/RAVZ4vG+BEuAsAG61E
	 xNvOz2AHNHBUd2GzwaW089oNfLe977pG5gYUNW/MiZbVbCgYf+WbXEbuG6VM/nVa7wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cC5jXgAH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3628B606A31D
	for <linux-pci@vger.kernel.org>; Mon, 14 Dec 2026 18:45:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cC5jXgAH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1A2A1F00936;
	Mon, 14 Dec 2026 18:45:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797273908;
	bh=XIxpyqg+esoyMBDudV5WEKA/4yRI6cL4wOPjtj37z/w=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=cC5jXgAHE1sVVefrbDsiKuf/kED7XKetZdAvR3lZ/JoHtnSBxLDwJ7UKqCCB0qdga
	 xxESNTOiNBjJC1CBly82szwqBNdb5BfIMsUaVZqYGjjkwbWG7K3F6H2dQcGoFuuHpx
	 MFXg4nG0IM9nxytZwm8Q5vmOAByypGVapSgYtne6SZ75Sxeo6k/rixnOLDJrFFlXVV
	 cPY0+K3Oj64Wi13uYQwa1Q34cHstd4D3B11IcOldful4M7jOpA3AVqy27xuuP3IUU4
	 Mmrzh+XCpQ5yxTfbyxbtSlubqDHeW7re6ch1Dtc4TDnTjOG4cf6WsaTESkCdflLqOI
	 ff38x1uCRno4Q==
Message-ID: <sashiko-outbox-269285@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 01/18] liveupdate: Export symbols needed by modules
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Matlack" <dmatlack@google.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261214182938.3188494-2-dmatlack@google.com>
References: <20261214182938.3188494-1-dmatlack@google.com>
 <20261214182938.3188494-2-dmatlack@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 18:45:07 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] liveupdate: module UAF and FLB leak on
  liveupdate_unregister_file_handler()
- [Medium] liveupdate: FLB refcount underflow race in
  liveupdate_register_file_handler()
--

commit 4b810318855040a0295622da06373569d130ba83
Author: Vipin Sharma <vipinsh@google.com>

liveupdate: Export symbols needed by modules

This commit exports liveupdate_register_file_handler() and
liveupdate_unregister_file_handler() with EXPORT_SYMBOL_GPL() so that
loadable modules can register and unregister Live Update file handlers.

> diff --git a/kernel/liveupdate/luo_file.c b/kernel/liveupdate/luo_file.c
> index 9bda37b0dc4f1..de6c7fe6f4fa0 100644
> --- a/kernel/liveupdate/luo_file.c
> +++ b/kernel/liveupdate/luo_file.c
> @@ -936,6 +936,7 @@ int liveupdate_register_file_handler(struct liveupdat=
e_file_handler *fh)
>  	up_write(&luo_register_rwlock);
>  	return err;
>  }
> +EXPORT_SYMBOL_GPL(liveupdate_register_file_handler);

[Severity: Medium]
Can exporting liveupdate_register_file_handler() to modules cause an FLB
refcount underflow while a module is attaching its FLBs?

liveupdate_register_file_handler() adds fh to luo_file_handler_list with an
empty flb_list and drops luo_register_rwlock before liveupdate_test_registe=
r()
or the caller's FLB registrations (such as pci_liveupdate_register_flb()) r=
un.
Callers cannot register FLBs first because liveupdate_register_flb() requir=
es
fh to already be on luo_file_handler_list.

CPU0 (module_init)                 CPU1 (/dev/liveupdate)
liveupdate_register_file_handler()
  list_add_tail(&fh->list, ...)
  up_write(&luo_register_rwlock)
                                   luo_preserve_file()
                                     try_module_get(fh->ops->owner)
                                     luo_flb_file_preserve(fh)
pci_liveupdate_register_flb(fh)
  /* adds flb to fh->flb_list */
                                   luo_flb_file_unpreserve(fh)
                                     liveupdate_flb_put_outgoing(flb)
                                       <-- refcount underflow

When luo_preserve_file() runs in that window, luo_flb_file_preserve() sees =
an
empty fh->flb_list and does not increment private->outgoing.count.  Once the
FLB is added, error rollback in luo_preserve_file() or later session teardo=
wn
calls luo_flb_file_unpreserve() over the updated list and decrements
private->outgoing.count on an FLB that was never preserved for this file.

If outgoing.count is 0, refcount_dec_and_test() underflows and saturates the
counter.  If another preserved file shares the FLB, outgoing.count drops to=
 0
early and invokes flb->ops->unpreserve(), freeing shared FLB state (or
panicking in pci_check_all_devices_released()).

On the incoming path, luo_file_deserialize_one() can also match fh before i=
ts
FLBs are attached, allowing luo_file_finish() to skip
liveupdate_flb_put_incoming() and leak the incoming FLB reference.

[ ... ]

> @@ -953,6 +954,7 @@ void liveupdate_unregister_file_handler(struct liveup=
date_file_handler *fh)
>  	luo_flb_unregister_all(fh);
>  	list_del(&ACCESS_PRIVATE(fh, list));
>  }
> +EXPORT_SYMBOL_GPL(liveupdate_unregister_file_handler);

[Severity: Medium]
Can calling liveupdate_unregister_file_handler() on a failing module_init()
path leave dangling luo_file->fh pointers to a freed module?

While mod->init() runs, mod->state is MODULE_STATE_COMING, which
module_is_live() treats as live, so try_module_get() succeeds in
luo_file_deserialize_one() and luo_preserve_file().  If a later init step
(such as pci_liveupdate_register_flb()) fails, the module unregisters fh and
returns an error, and do_init_module() unconditionally calls free_module()
without checking for references acquired during MODULE_STATE_COMING.

CPU0 (do_init_module)              CPU1 (/dev/liveupdate)
mod->init()
  liveupdate_register_file_handler()
                                   luo_file_deserialize_one()
                                     try_module_get(fh->ops->owner)
                                     luo_file->fh =3D fh
  /* later init step fails */
  liveupdate_unregister_file_handler()
  return err
free_module(mod)
                                   luo_retrieve_file()
                                     luo_file->fh->ops->retrieve(...)
                                       <-- use-after-free

liveupdate_unregister_file_handler() returns void and does not track or rej=
ect
active luo_file instances, so later operations such as luo_retrieve_file() =
or
luo_file_unpreserve_files() dereference freed module data, call into freed
module text, and call module_put() on the freed struct module.

Even if the module stays loaded when liveupdate_unregister_file_handler() r=
uns
with active files, luo_flb_unregister_all() empties fh->flb_list and removes
unused FLBs from luo_flb_global.list, causing luo_flb_serialize() to omit t=
hem
and later unpreserve or finish paths to leak their FLB references.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214182938.3188=
494-1-dmatlack@google.com?part=3D1
