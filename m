Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797944810;
	b=f8CWhCEyQGQE6xKzN4KfyKVzMiyhMlB9WyWwyuRaR8P1GfUmIp08GqOYxM2k1wqOLwBU
	 De/cbzPsiUPJD37YElWvyLhgoEZE4w9zWuyUFdS4rYaBtFJITWY1z6MU/e9/tpY3s8VdT
	 78E1ZtPknS0/7GJzK9Rvv8qyYtR47apqYk9V4S/dv2H8IC/+xu7V+aDPxRQPb73mpj9st
	 Drgc3vZxL6pHbu+Y9WoF+CHKmmg2uxESoF8bgur9e0HTdQYzWFHJt78A1Qgrf2pKmwZb4
	 F21oiSSQtoR1r4QEjDzw7jZYaQ5xdCuoL/IbunYa0nopNlLvsmLes5EpULsDteDtbdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944810;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XyPD4k3GPCgKaOznvbGgOT2cHovPzypPqN0PKcDerIo=;
	b=14qXcQoWdF1MKufJNQthHYRb1/3ukxb+Q0ik6bLNMpsix8Y4ez/In4Yj1mUCRyUcOyH6
	 fb0gb8TAdFYtbEAFgGzQyhVjsZ7+q2n46UjI5GPwzs8ftti3ND1sr/wekQukPS6rhrdNU
	 km7hvlmi5ePzpTJWrtn1zwSfvPa6mtZcqq5TWIe/CMST3eFl84dQSh+8wfk4RT3uzfgq7
	 RtwiKEFwM6J6JNIRzh4BsVFWDXplNWZFcmD5ZVtOYNWHnknMqUgP53egaBo4Fjy8bf1rt
	 uNieceyDC5OKBNPpUjhSa9xLpS52JFI2Mv9rKDgifOL49cgcj1DaA17kKw+7KHvuUWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fOFYgBIu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC1DF606A31A
	for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 13:06:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fOFYgBIu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 182331F000D9;
	Tue, 22 Dec 2026 13:06:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797944810;
	bh=XyPD4k3GPCgKaOznvbGgOT2cHovPzypPqN0PKcDerIo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fOFYgBIuET4/RQqVPALP8S9gOJp0JFHxlQIqQsxaR8cIYTAS6YQ+fSeK3QfJV4q8P
	 Ub50FfHJJVmpy1FRA26dJWVY27eBTTOXX2zc6mnLpcbO9nyDBgLabJtAtgiZmuSnxV
	 hJhjTC4SLvl2tPuYF7aOqhst1p0WC/A1o4esyrEJizbF//Z98VfivJ4uipjrVBsgYg
	 m8B+KQ19SQxNXzXWCNzb/tL3Kgk59rBlWVOJm5qU6U3YzyAN2GLZ+2+r98sthzMygx
	 bG/C7mAoxvpcdhqqYUq+CltkmnKTE3NLUI7EtxOeLDk9QFwIk4PYN7+miCViQHb5NN
	 SRq+c/2WtCuGQ==
Message-ID: <sashiko-outbox-284350@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/3] PCI: Deprecate pcim_pin_device()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Philipp Stanner" <phasta@kernel.org>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261222125739.777603-4-phasta@kernel.org>
References: <20261222125739.777603-1-phasta@kernel.org>
 <20261222125739.777603-4-phasta@kernel.org>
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
Date: Tue, 22 Dec 2026 13:06:49 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] PCI: pcim_pin_device() deprecation advice omits implicit MSI
  devres teardown
--

commit f06f514df84881b10be338c529ef4972c453be37
Author: Philipp Stanner <phasta@kernel.org>

PCI: Deprecate pcim_pin_device()

This commit marks pcim_pin_device() as deprecated in its kernel-doc
comment and advises callers to manage device enablement manually with
pci_enable_device() and pci_disable_device().

> diff --git a/drivers/pci/devres.c b/drivers/pci/devres.c
> index fe69c8c96a4ff..47da2a4d60d6c 100644
> --- a/drivers/pci/devres.c
> +++ b/drivers/pci/devres.c
> @@ -398,11 +398,15 @@ int pcim_enable_device(struct pci_dev *pdev)
>  EXPORT_SYMBOL(pcim_enable_device);
> =20
>  /**
> - * pcim_pin_device - Pin managed PCI device
> + * pcim_pin_device - Pin managed PCI device (DEPRECATED)
>   * @pdev: PCI device to pin
>   *
>   * Pin managed PCI device @pdev. Pinned device won't be disabled on driv=
er
>   * detach. @pdev must have been enabled with pcim_enable_device().
> + *
> + * This function is deprecated and should be removed. If you're ever in a
> + * position where it seems useful, you should manage your device enablem=
ent
> + * fully manually, with pci_enable_device() and pci_disable_device().

[Severity: Low]
Should this deprecation note also warn that dropping pcim_enable_device()
disables automatic devres MSI/MSI-X teardown?

pcim_enable_device() sets pdev->is_managed =3D true, which lets
pcim_setup_msi_release() in drivers/pci/msi/msi.c register
pcim_msi_release() via devres.  Callers like ahci_init_one() rely on this
and do not free their IRQ vectors on probe failure or detach.

Following this advice literally without also adding explicit
pci_free_irq_vectors() cleanup will silently leak MSI/MSI-X vectors, so it
would help to mention that requirement here.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222125739.7776=
03-1-phasta@kernel.org?part=3D3
