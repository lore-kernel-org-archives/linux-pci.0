Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798631455;
	b=i9Z33s7Si4wq0xgbfXE0mvx9TZoVQUb8c7i67cvujGFp36sp3dNRNF++eHrXuH9DMH57
	 Jdu5IU0b+uXD8PeSDd4NNtAwSTgPTST+PFLJ5tHb4gGMLdwYVmUsX+U56Ylt3BOBsPL1y
	 Xc4rt19XLQy3Uq1ExRmAbrqo/2Lts0680tzSB/dW2ud5QstZFzO4iYyF7looi8Tm48NXj
	 qLQbRULSqiyK/X0feWvHwDjQqq+op1p02Q8mJ4Z3BqY+OCJwsEAyyTNjbUzc6guLNkDJN
	 6R0mNHzInbijt8nvOZGvXGW86cJ4kmtFQc0Huo8ThFVT1+1t+CNum+1WV/DmpBAkauQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798631455;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=STDZBLw8x2VDLh+OmLlpM7BRyCCuXTshJppxH75HOtg=;
	b=r9NHgIPElXag7Gc7S+hegfdYyMzu2qaZBW2HFIFq9Oz/xhXC3cescl8EeQAsm5lTTmx7
	 XC0HA3Bmi08QtbjELdLcjpBLs5zAyVwlmHlFfz4whUBNlcw1Y9hK/2sU3p+NpatAIH4kv
	 XvPnqPs4Du8IHcTujVm6tkOEYKhkgB9lzetX9zoWpQmcP8OzxYYxugqJj21KqgzBfENgs
	 mbbbGCoqUuFYoX0B4fYf3prmITfquLurIZf0wzv92HBQngbvXwFDGp7YuW9/ppsObO7ov
	 4tZxzAvB0Cxig/BiPbwiHa0voUlPTvXbxxuEe6Kv3FDLF75SJnjQsbfOIy7fhvJSyog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S3JBLxbo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29628606A31F
	for <linux-pci@vger.kernel.org>; Wed, 30 Dec 2026 11:50:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S3JBLxbo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A47361F000D9;
	Wed, 30 Dec 2026 11:50:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798631454;
	bh=STDZBLw8x2VDLh+OmLlpM7BRyCCuXTshJppxH75HOtg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S3JBLxbojRGEvOY6lQGrVU60X7xuLmldL282qWHjzknmPDq7kPeEubhPMJhpyFxka
	 h8ZZdQmDy6WY4HhaP6oZjqad/+PTJNcOzxt7SJkG5VAnfivQ5Ut5u3xaiwEp7dTUNE
	 j2uKWWVv48g0BtBRdgCA3ctxblw+/BR584BEyBzTR20upst9MKg9obvkNUZsEhWaYX
	 lAiUdSG1de738Wudxy3w1xxyfIqrjV2Opy6MBb+zRj9PtX8wlxZqAeJB8zgK7JNh9Z
	 0O5Y2JmGq4BU9cgUk5ItHR6whkA3aVBlfgeno7OzOqJ0vEMfondUyipRadDm812CwM
	 9HFxz3+EHQsqQ==
Message-ID: <sashiko-outbox-292776@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] PCI/PM: Restore bridge bus numbers before platform
 power-up
Reply-To: sashiko-reviews@lists.linux.dev
To: "Olliver Schinagl" <oliver+list@schinagl.nl>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261230114054.18269-1-oliver+list@schinagl.nl>
References: <20261230114054.18269-1-oliver+list@schinagl.nl>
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
Date: Wed, 30 Dec 2026 11:50:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] PCI/PM: pci_pm_restore_busnrs() unused when CONFIG_PM=3Dy and
  CONFIG_SUSPEND=3Dn
--

commit 33b1a81ae345b176fb054877540617e68eeb5563
Author: Oliver Schinagl <oliver+list@schinagl.nl>

PCI/PM: Restore bridge bus numbers before platform power-up

This commit adds pci_pm_restore_busnrs() and calls it from
pci_pm_resume_noirq() to restore a PCI bridge's saved bus number register
before platform power-up on system resume.

> diff --git a/drivers/pci/pci-driver.c b/drivers/pci/pci-driver.c
> index 2748ca22e9cf2..661db237baed7 100644
> --- a/drivers/pci/pci-driver.c
> +++ b/drivers/pci/pci-driver.c
> @@ -614,6 +614,27 @@ static void pci_pm_default_resume(struct pci_dev *pc=
i_dev)
>  	pci_enable_wake(pci_dev, PCI_D0, false);
>  }
> =20
> +/*
> + * Firmware power-up methods may access devices below a bridge, which th=
ey
> + * find through its bus numbers, so put those back before powering it up.
> + */
> +static void pci_pm_restore_busnrs(struct pci_dev *pci_dev)
> +{
> +	u32 saved, val;
> +
> +	if (pci_dev->hdr_type !=3D PCI_HEADER_TYPE_BRIDGE || !pci_dev->state_sa=
ved)
> +		return;
> +
> +	/* No power yet, pci_restore_state() restores it after power-up */
> +	if (pci_dev->current_state =3D=3D PCI_D3cold)
> +		return;
> +
> +	saved =3D pci_dev->saved_config_space[PCI_PRIMARY_BUS / 4];
> +	pci_read_config_dword(pci_dev, PCI_PRIMARY_BUS, &val);
> +	if (val !=3D saved && !PCI_POSSIBLE_ERROR(val))
> +		pci_write_config_dword(pci_dev, PCI_PRIMARY_BUS, saved);
> +}

[Severity: Medium]
Will pci_pm_restore_busnrs() trigger a -Wunused-function warning when
CONFIG_PM=3Dy and CONFIG_SUSPEND=3Dn?

pci_pm_restore_busnrs() is defined inside #ifdef CONFIG_PM, while its only
caller, pci_pm_resume_noirq(), is inside #ifdef CONFIG_SUSPEND.  With
CONFIG_WERROR=3Dy this fails the build.  Moving pci_pm_restore_busnrs() ins=
ide
#ifdef CONFIG_SUSPEND alongside pcie_pme_root_status_cleanup() would avoid
this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230114054.1826=
9-1-oliver+list@schinagl.nl?part=3D1
