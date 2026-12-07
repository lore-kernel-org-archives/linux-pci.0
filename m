Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681334;
	b=Qce3AarcKSd6ICHqjh0i2xG0MsWW0RuwL3875ZGE6ypU64Lgbs17L4uQ+aCJOaCQ7+Qh
	 lde0svUCjIampvNv40YL/fxZoystd9E+rsc5AhazlINC2dWVh58QgLi8FcT91t2F1dHw6
	 QPJObn6TnbSRTHRg7r4drs/8DTV3HEeKkgrIbIBrrpwJ54qaUtQtD2ClJujJQtyL0XXWv
	 94+chkmfsfbhGmp9i2yWcV8/P7AesZzEKrpRP4eAgnpeyBURWRABoe0m33gCwNKdT+YyI
	 rfR5F9Ckxm0SAgNQLjZH/FT+g7bcJsOMK1EFgrz/am7H1SLahDf0HaBGtzRcTf7AhBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681334;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=C1s0YZ8RHlJfkmwLIztda3JGezquY0ZtXzY+nuvyWqs=;
	b=cHzhpUazvFjodN42BhVM/BSu1AJBPEeuQdjXl+wMQPZ/UbxYxJPiYeRKhFkDFys9hE3U
	 3OtemrMT+dkhaRJ1XV3BjdD4wc6//JWdy3mzWu3TZ5/cXGVrgdnsDXwJnZ7vHOnm6UlZt
	 A0AwRgLBvE5CH1sK6kGUKKMgsKl1RfFrFbJKPsbxPTjzIDb465H0vvN4BnIH75sV2wJwP
	 rueT95ZIP+3TRaPBPgN4WPfqLbktAiQkxBbQhfuPALGPq7tHF9bQ+agnOxdegfhbIKrsQ
	 pBEIK+wS8TS7yuYb2TJkXh66DT8eSb3xzCT/R2F62edVyEn1+TOt4/yqO6sLg8cgp5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kJVj7VWA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAAC360A261A
	for <linux-pci@vger.kernel.org>; Mon,  7 Dec 2026 22:08:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kJVj7VWA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79BFC1F0093B;
	Mon,  7 Dec 2026 22:08:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796681333;
	bh=C1s0YZ8RHlJfkmwLIztda3JGezquY0ZtXzY+nuvyWqs=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=kJVj7VWArQ02geLM08wdWp4zJ8f5sPe7CPHQrURn2M7NtkAAHwemsVM+NA3xsia1A
	 1oE+RMksfUHVxto5ee/ACg1QOHB5/KkqopMtdWsigqDkgVR4+V+STY5444JSZ7248I
	 x0pfyi1p3CR3Yu0aFPXQ7tXss0+zBgjcMtqdCIjPctCRcQbUrvNPiN+Dj0E9t8lYEu
	 FcDYH/UsfV59idzdXyix1Cu/4gk+Kj21mF/zAsEsvAozTxv+VIy7aiZStIIhYBChos
	 zzZVILs1tTI883kB1+A/86Zy2GR+oUDDoiJlUdMD5T0lZHg+6fCNeQzS7hQpImKSdz
	 ptLrSl+QYYZsQ==
Message-ID: <sashiko-outbox-255244@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/7] PCI: Don't log disabling an already disabled bridge
 window
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?SWxwbyBKw6RydmluZW4=?= <ilpo.jarvinen@linux.intel.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261207213748.2954-4-ilpo.jarvinen@linux.intel.com>
References: <20261207213748.2954-1-ilpo.jarvinen@linux.intel.com>
 <20261207213748.2954-4-ilpo.jarvinen@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 22:08:53 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] PCI: pbus_disable_unused_window() sees size 1 on
  zero-initialized windows
--

commit b0e4408d683e2ed0f1bf8f0694c65a0eb411f543
Author: Ilpo J=C3=A4rvinen <ilpo.jarvinen@linux.intel.com>

PCI: Don't log disabling an already disabled bridge window

This commit changes pbus_disable_unused_window() to check
resource_size(b_res) and IORESOURCE_DISABLED instead of
(b_res->start || b_res->end) before logging that an unused bridge window is
being disabled.

> diff --git a/drivers/pci/setup-bus.c b/drivers/pci/setup-bus.c
> index 536819e19062c..65fd7def4bebf 100644
> --- a/drivers/pci/setup-bus.c
> +++ b/drivers/pci/setup-bus.c
> @@ -1059,7 +1059,8 @@ resource_size_t pci_min_window_alignment(struct pci=
_bus *bus, unsigned long type
>  static void pbus_disable_unused_window(struct pci_bus *bus,
>  				       struct resource *b_res)
>  {
> -	if (bus->self && (b_res->start || b_res->end)) {
> +	if (bus->self && resource_size(b_res) &&
> +	    !(b_res->flags & IORESOURCE_DISABLED)) {
>  		pci_info(bus->self, "disabling bridge window %pR to %pR (unused)\n",
>  			 b_res, &bus->busn_res);
>  	}

[Severity: Medium]
Does this regress zero-initialized bridge windows into logging bogus
disable messages?

On architectures where pcibios_fixup_bus() does not call
pci_read_bridge_bases() (such as arm64) with preserve_config false, bridge
windows remain zero-initialized (start =3D=3D 0, end =3D=3D 0), and
pci_bridge_check_ranges() sets their type flags without IORESOURCE_DISABLED.

Because resource_size(b_res) computes end - start + 1, it returns 1 for a
zero-initialized resource, so pbus_disable_unused_window() now logs
disabling [0x0000-0x0000] windows where (b_res->start || b_res->end)
previously suppressed them.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207213748.2954=
-1-ilpo.jarvinen@linux.intel.com?part=3D3
