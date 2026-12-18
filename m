Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797627798;
	b=0IccErF/MZsoC6/TWfnftamTAtqyCrt20Lt+KX2B8jLtPcI+4P7qaZWD6XoDCBVksuB4
	 GCTUbiwlVN/0phZsFPa20jTr1eScANcDXRcLy8wsL51X9+WOGaPQjjzs3NxooXQ1cjUL/
	 TdSUv2HRLO5rzyyvyFRsAG6Ok+Ub23pWWY+6aq2XGWKl5XgbrBS6Cxqvy/UD1Hebot1cS
	 6Afa10hT5ioLi490J99Yo6GoDa0Jliir6xRdjmnyQQuwCHSfWMwuoRB0PzaU21mRuESSM
	 LT/slZUx/rTDTKAIU2xr0QmOWrjzSp18rWyA6xNSvphpkXCg/lzDh5XY7sJ0u/OR3/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797627798;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mBUnJW4W0H/ex2UCi6O+qBx9wUN5fJak+6B1DMGgAX8=;
	b=wcPKQTIB/frZT3mUyJiZRyOohhmzfF8N0A2HPUi5R5XebXrVuqoN/DnKSd4yKovfC5uR
	 1O7PfltAo0V5kAKJgqu0uDC68zDoXhzo7n46hC1hIAYQltshNmAx+YJQ/P4m2m4bFlKsB
	 xrC9jlkC0afnY5oIFA0KpgUGM1dZ6YMtpjTIksGMJH7EGTUc0WSfgfvLcKuSUhLu6hccn
	 axqJqBSG6CismbVvoqe+aBO9BipkmIKmmTD0SjwIOvp2O8vcrXT+InotZBwJgA0VKt7jl
	 f//WRHKfziT4bAc3TTUFThgze7f8d3sG5kKwsb8SkH90Uc9pemyS4W3eN7DAwvBIUyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LYL4S2F8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 317DC606A32D
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 21:03:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LYL4S2F8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E4F81F000DA;
	Fri, 18 Dec 2026 21:03:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797627797;
	bh=mBUnJW4W0H/ex2UCi6O+qBx9wUN5fJak+6B1DMGgAX8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=LYL4S2F8GbL1B21VHo5zDtpNETRHQUfsQwHyq1yCLO0mN7a3uFA6sbGRYgmZNU8Pr
	 sqwUIontbdJrp8IcGAszAdV9uL8ex4nC/3eE/t2KLN+x8sYOOrg0rul3ENrcKzY0wG
	 /rNfHe5telg/45/Cok+pg1K2WyVn08h3DTxsy98GGiAdzEwaMDT41T+ckgQSsxfnhT
	 uR6CZ4bZj/z7EhjpqhmmHUrAGqWGF/njmrElLQWpOmaOhgoBR54O1xzNxrYgx2i0ux
	 +sQnnD/USVkJWQ4uJQm3FRwiy9m9HAO5KrlunfHcWxuNWxS45lFygfHES+uzUDB6VV
	 EwqxMcR46FBIw==
Message-ID: <sashiko-outbox-278670@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] PCI/ERR: Don't report recovery of devices
 disconnected before resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Priyank Rathod" <rathodpriyank@google.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261218204845.2828767-1-rathodpriyank@google.com>
References: <20261218204845.2828767-1-rathodpriyank@google.com>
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
Date: Fri, 18 Dec 2026 21:03:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] PCI/ERR: OOM fallback in report_perm_failure_detected()
  mishandles devices
--

commit 2db6747b264d3874ed975ad2ac471d38179223bc
Author: Priyank Rathod <rathodpriyank@google.com>

PCI/ERR: Don't report recovery of devices disconnected before resume

This commit tracks devices that enter PCIe error recovery in
report_error_detected() and skips untracked, stopped, or removed devices
during later recovery phases so disconnected or removed hierarchies are
not reported as recovered.

> diff --git a/drivers/pci/pcie/err.c b/drivers/pci/pcie/err.c
> index a450146fb285c..d2825d49fc36e 100644
> --- a/drivers/pci/pcie/err.c
> +++ b/drivers/pci/pcie/err.c

[ ... ]

> @@ -114,10 +259,19 @@ static int report_normal_detected(struct pci_dev *d=
ev, void *data)
> =20
>  static int report_perm_failure_detected(struct pci_dev *dev, void *data)
>  {
> +	const struct pci_ers_detect_data *detect =3D data;
>  	struct pci_driver *pdrv;
>  	const struct pci_error_handlers *err_handler;
> =20
> +	if (!detect->oom && !pci_ers_detect_contains(detect, dev))
> +		return 0;
> +
>  	device_lock(&dev->dev);
> +	if (pci_ers_dev_removed(dev))
> +		goto unlock;
> +	if (detect->oom && pci_dev_is_disconnected(dev) &&
> +	    !pci_ers_detect_contains(detect, dev))
> +		goto unlock;
>  	pdrv =3D dev->driver;
>  	if (!pdrv || !pdrv->err_handler || !pdrv->err_handler->error_detected)
>  		goto out;
> @@ -126,16 +280,21 @@ static int report_perm_failure_detected(struct pci_=
dev *dev, void *data)
>  	err_handler->error_detected(dev, pci_channel_io_perm_failure);
>  out:
>  	pci_uevent_ers(dev, PCI_ERS_RESULT_DISCONNECT);
> +unlock:
>  	device_unlock(&dev->dev);
>  	return 0;
>  }

[Severity: Low]
Can the detect->oom fallback in report_perm_failure_detected() both miss
devices that entered recovery and notify newly hot-added devices?

When pci_ers_detect_add() fails past PCI_ERS_INLINE_DEVS,
report_error_detected() still notifies remaining devices without recording
them.  If such a device disconnects before failed:,
pci_dev_is_disconnected() skips its permanent failure callback and uevent.

Conversely, a healthy device hot-added below the bridge after
report_error_detected() is neither removed nor disconnected, so with
detect->oom set it bypasses pci_ers_detect_contains() and receives an
unpaired permanent failure callback and PCI_ERS_RESULT_DISCONNECT uevent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218204845.2828=
767-1-rathodpriyank@google.com?part=3D1
