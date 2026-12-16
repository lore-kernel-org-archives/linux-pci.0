Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429453;
	b=bMFjIq4WqjVWs0dlbPsmJM6VHyy0Pd/f+WYKd4ZGzDSXN2YOs6ZFTsELnZaHRHgLNXdQ
	 a8aUgu5/hFimmb9lIfqUXNNTwkg+8uNtMvMHzAPGCKe7Mg7mRabrJQfT+cSObBX+jAZ0r
	 2KEqhmNh/28pLZKSnxDaSdiekSgTgCqPJDliTL8ocoZvJ+3DprGGp8TQmEShdHwoy4eVh
	 PyEfjwx/dWg9UD0CjpQx1cjE5S5GVMkWNFEZRg/4Dfi3VWbETi1A2mm6N2QRxkPfCZEK/
	 Y1QtcDkFF88pjesW5UGkZJncOewJ2dTDijR9/1BTm1PA16u70JnCqAbEPVFSfjQ3lrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429453;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2s4gT4BTgNKvvRPwVWQM8Hy1DYskKRaYRZmKLeoOfGQ=;
	b=SBTVaKf8KziUUe5q7G/RX16XM+fOrKlPpb9VH7aueh5hw3UuluLaavS+b+0lpIHC3MO4
	 x+kmvWpNJHVlDRM3HeZW0puBiSXHU9ZrPcKrRUsNvKFswufYtmakcHVgSMCijuoexkEBb
	 yzf20tIEV+pJMojhi+RwJh1eMaOpiHMiy/nDh3HZBSTW19k+tUAgFwRcEQiR1PSmMY1yx
	 mgk5jR38ILtjADad71QbfJa/DGcCq4GYZ3PSAruzitXfmt8HX8if3wENEbZ7XNtonLOST
	 fGLO7CM62CdKfx9pfbj05tsnFb2nFGEWEKa/lqUG0Olh6TJSyloOdsH1mu0kokqwnsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CCy4s7lK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA9F7606A320
	for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 13:57:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CCy4s7lK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EF5F1F01565;
	Wed, 16 Dec 2026 13:57:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797429453;
	bh=2s4gT4BTgNKvvRPwVWQM8Hy1DYskKRaYRZmKLeoOfGQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CCy4s7lKqk3HV12IrXBpLvsiJUX1YKRaMLZkTrc1+9G0qfbCOLp3cOy1umBcKUDyk
	 bmNxdM/JJGjetLfXltGO+IX/NIKd0Eb3NUBkkmCROpAbUvvcPlhH0ZwVwKQUtO7o1J
	 o9eea/neJ911G7By2XMg2PV0NdwssathM1dm2Y2hmqIqHC3KU2u0TjpZYuWsTE8mNU
	 DbdAelVpf9YaD2eivOiprhcr1JqfszkGvWBXGqNWIHnlhiwCpxQlSMFEZeJUKUz50l
	 jjdSlBxfqDllbh6QJgbIUi3kAhzSvr4bJgWUYoScOOdZn5WWyiTAo+F0WT6019BOPV
	 ajCCZmEVpNu2A==
Message-ID: <sashiko-outbox-273127@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI: apple: release MSI parent OF node after parsing
 ranges
Reply-To: sashiko-reviews@lists.linux.dev
To: "Minwoo Choi" <binast.c@proton.me>
Cc: =?utf-8?b?bGludXgtcGNpQHZnZXIua2VybmVsLm9yZw==?= <linux-pci@vger.kernel.org>
In-Reply-To: <uFWey4yJZErleDBt5kv-VaAXGQYiYvYPGOs6YNOlyXniqE8kigmWB5qwl3N3byUXY2nuTvOjIGF99fPw4FKrwZ1hX5HpAKDK7DWLlFN2E5Y=@proton.me>
References: <uFWey4yJZErleDBt5kv-VaAXGQYiYvYPGOs6YNOlyXniqE8kigmWB5qwl3N3byUXY2nuTvOjIGF99fPw4FKrwZ1hX5HpAKDK7DWLlFN2E5Y=@proton.me>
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
Date: Wed, 16 Dec 2026 13:57:33 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] PCI: apple: premature of_node_put() before
  irq_find_matching_fwspec()
--

commit c678e74e4c99d4373c457db435464012f273af7d
Author: Minwoo Choi <binast.c@proton.me>

PCI: apple: release MSI parent OF node after parsing ranges

This commit adds of_node_put(args.np) calls in apple_msi_init() to
release the device node returned by of_parse_phandle_with_args() on the
of_property_read_u32_index() error path and after
of_phandle_args_to_fwspec().

> diff --git a/drivers/pci/controller/pcie-apple.c b/drivers/pci/controller=
/pcie-apple.c
> index bb6f1e58d68fe..144d94e66d88d 100644
> --- a/drivers/pci/controller/pcie-apple.c
> +++ b/drivers/pci/controller/pcie-apple.c
> @@ -697,11 +697,14 @@ static int apple_msi_init(struct apple_pcie *pcie)
> =20
>  	ret =3D of_property_read_u32_index(to_of_node(fwnode), "msi-ranges",
>  					 args.args_count + 1, &pcie->nvecs);
> -	if (ret)
> +	if (ret) {
> +		of_node_put(args.np);
>  		return ret;
> +	}
> =20
>  	of_phandle_args_to_fwspec(args.np, args.args, args.args_count,
>  				  &pcie->fwspec);
> +	of_node_put(args.np);

[Severity: Medium]
Can this of_node_put(args.np) cause a use-after-free in
irq_find_matching_fwspec()?

of_phandle_args_to_fwspec() stores of_fwnode_handle(args.np) in
pcie->fwspec.fwnode without taking a reference.  At this point no parent
IRQ domain has been found yet, and devm_bitmap_zalloc() can sleep before
irq_find_matching_fwspec() runs.

Under CONFIG_OF_DYNAMIC, if args.np is detached with no parent domain
holding a reference, of_node_put() frees the node immediately.
irq_find_matching_fwspec() then dereferences the freed
pcie->fwspec.fwnode via domain ops->select callbacks or to_of_node().

Even after lookup succeeds, pcie->fwspec.fwnode remains unreferenced and
is later dereferenced via is_of_node() in aic_irq_domain_translate()
during apple_msi_domain_alloc().  Keeping args.np referenced across
irq_find_matching_fwspec() avoids the lookup use-after-free.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/uFWey4yJZErleDBt5kv=
-VaAXGQYiYvYPGOs6YNOlyXniqE8kigmWB5qwl3N3byUXY2nuTvOjIGF99fPw4FKrwZ1hX5HpAK=
DK7DWLlFN2E5Y=3D@proton.me?part=3D1
