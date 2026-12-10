Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895787;
	b=wYzAruW87u0i+o+4CjiDgezdFfuIa6CT6VoveR6iYtFHbzAfOdnmupdoEAZVrTLtPBtZ
	 YIMZ8CjasFVkpng6F0GmR/t8f1ThUYwbfUtRDxfW76jIFXl6P4DCr9YRvdEAZWZul0Mar
	 dpkyYR1B9PBS+V6o59JP3UjgpylonkuHsSVmaI288P1CwzETuHgdWtdrjAK3P4VdiEehW
	 aFteF0wpvu54SZfCn8xrsYE/ZF9DPF1qxxk+fz8tJ3tPK9JOBF5gz2HGZAumq46wNZjCi
	 qa05cL3A2txa1kjdO4YywjYEU4jUGVwpDXMmdqSeuDKFuaktYQWEvCp9QVvznLDpRYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895787;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SkC/ryt8jqVJlS+UCRw2G39134F3VEs74HkklBGhx10=;
	b=ySSCCARZfDXXD9O9mpOC5lGnQs04B6mtEFNmYiu2U3D48E25PZulHZEB3oISav3JuirC
	 IdX3NV7/qWtX1aq94llDodkscaEy36VsgqNUUfFSUWUcjXGaY53QkUdwLnLkPO3q5D08+
	 0iVkxP8ZIqRfByG7VCGRONmqbaK0jW7W7E3iRcaxAv3WxZaEOKc5wS5ALcvgkuJF5AKrS
	 2+t9rxU6veIYoTIpzS7bQhduZRjt9juOZCnJEcUu86Uh6HitH70usnl2SbhfVmhcIB1ks
	 RdCIfe0A/YHQ4+ilf4Q1+SOsCschGu6XpTKEVuwpU06oGt5Liy1XdjpEwypX6qqdsLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BclHSWLR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0B85606A323
	for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 09:43:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BclHSWLR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37DF31F00A04;
	Thu, 10 Dec 2026 09:43:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796895787;
	bh=SkC/ryt8jqVJlS+UCRw2G39134F3VEs74HkklBGhx10=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BclHSWLR2IfrQXn2RBQQRhVTXozheiF4WIbvMcoxl2o6cIH1DzTbkWKDG7r3DZghQ
	 HmxoiDY/upPSP1jxs3Oq6wDtSeM2JARMKkMwvTwSyo8F+m4ELo+T3lm+9QAuNDx1jA
	 p5nGy0ijJvx+uO3c5LmpRz2HHsomYeA2Hr0pTGwU8d5RRPHlRZv/wxxIF3LtbJxzGF
	 RsCdrf4oG6UktvMs5rbYA61hMCjGE+85l9mM0eH/yS5+INRlMUWUSDa6zaWyNfn4IF
	 4m4OCLhaplI3+Lj7Ee8GypGLH6ZOhAIcSuluzTo9N7RZXwlhqgJAF271mLeQ2klhhA
	 n+tQ77WxbDOdQ==
Message-ID: <sashiko-outbox-260708@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI: j721e: Fix runtime PM reference imbalance in
 j721e_pcie_ctrl_init()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hans Zhang" <18255117159@163.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261210092608.1907927-1-18255117159@163.com>
References: <20261210092608.1907927-1-18255117159@163.com>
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
Date: Thu, 10 Dec 2026 09:43:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] PCI: j721e: runtime PM usage underflow on
  pm_runtime_resume_and_get() failure
--

commit 947bc1b4bdd836844d9e6c74d79fdd1850ca1a6a
Author: Hans Zhang <18255117159@163.com>

PCI: j721e: Fix runtime PM reference imbalance in j721e_pcie_ctrl_init()

This commit adds an error path in j721e_pcie_ctrl_init() to power the
controller back on if strap programming fails, and switches the
pm_runtime_get_sync() call to pm_runtime_resume_and_get().

> diff --git a/drivers/pci/controller/cadence/pci-j721e.c b/drivers/pci/con=
troller/cadence/pci-j721e.c
> index ae29ab4194d41..15c50a61db96c 100644
> --- a/drivers/pci/controller/cadence/pci-j721e.c
> +++ b/drivers/pci/controller/cadence/pci-j721e.c

[ ... ]

> -	ret =3D pm_runtime_get_sync(dev);
> +	ret =3D pm_runtime_resume_and_get(dev);
>  	if (ret < 0) {
>  		dev_err(dev, "Failed to power on PCIe Controller\n");
>  		return ret;
> @@ -336,6 +336,10 @@ static int j721e_pcie_ctrl_init(struct j721e_pcie *p=
cie)
>  		return 0;
> =20
>  	return j721e_enable_acspcie_refclk(pcie, syscon);
> +
> +err_power_on:
> +	pm_runtime_resume_and_get(dev);
> +	return ret;
>  }

[Severity: Medium]
Can pm_runtime_resume_and_get() leave dev->power.usage_count unbalanced
when resuming fails?

Unlike pm_runtime_get_sync(), pm_runtime_resume_and_get() calls
pm_runtime_put_noidle() on error, so dev->power.usage_count stays
decremented from the earlier pm_runtime_put_sync().  j721e_pcie_probe()
then calls pm_runtime_put() at err_get_sync and underflows it.

Keeping pm_runtime_get_sync() (which is not deprecated) would preserve
the caller's reference on error.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210092608.1907=
927-1-18255117159@163.com?part=3D1
