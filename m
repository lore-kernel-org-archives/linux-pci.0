Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798656922;
	b=s7oL1MLNC43oicK1089DMe6sjJZFZnDaDpg6q5EyR88lhv8YIe6LehVK+lsxSdPA8Aul
	 Lo21zp5scL2TuggJf7OChsufq3vvHkN9tnU9rmoDex2b3UPMTpFjNuC4AZZDQb6Z/Krvj
	 t4REMSbxkiZvwiAqbYUmkWMHE7DBptmubvrbwkN9I4n2na4d5YDOCT4F0BW3yTy9dMrUJ
	 VOzJEu5pHBuDq7ibK89bqfKpUt1/ED1bSsYrF4q885m/kjAaONjqBxEECYyHo9gOUr4Ic
	 KyV5TkzRrgLB9ISlopcUGBjXXpIXRteH9heCYYqQ+4jgKLjngDLzBsJwENQII17VE0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656922;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SPgG3UsisDLa943kC5+DWL57uOCyxbBCyZWGbKncF2E=;
	b=orE9r2gQheUOizNcfPmbyPA4uhUeSa51azsBCgCLpEB1b7Da1+Tp0eHeYMNFZp/dXXcK
	 /+78THoCaFzK4DSpfYW3jiiFR6KUQKELHu9PZsUzOwsAIayJgJ4dU8s6rlZV5UdyUywJk
	 zvdIFkFf2oFSznCgZbJvG7kYJywxs/h4tk+wjnbehhleOubQEGKsVhUdAD2Buq3Sx9Aa7
	 WbFW2T/6OZtv7Wml2RM08B9thuJDmP22LniIlG0PPa1IphAKgRB7m2uYzMPf3Bhu+/Y4S
	 C6qz4NZfKasNjy2IKmPd82Qim8UqjxfvX4unLbOrRLPgvHFoBCwCrDLHPIS69CUFFgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iDsvsEP9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31A13606A31F
	for <linux-pci@vger.kernel.org>; Wed, 30 Dec 2026 18:55:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iDsvsEP9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B28891F000DB;
	Wed, 30 Dec 2026 18:55:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798656921;
	bh=SPgG3UsisDLa943kC5+DWL57uOCyxbBCyZWGbKncF2E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iDsvsEP9HiuoaA8ttlwxsR+eqYS3SQr10PgFr0+FJJzQLViCH9MG96jrAEBtWAQuU
	 lQJIYTDKGlJ47+28pmY1S+RH1XClHMVK0tP0yc12AUxEnbXxMAFari8jnX/sQVeil3
	 G1CxZtxD9Azf1CbbRfmHgoUJ2JhKmm8bSgmMJBL2AAhuq1bHPduE8ImRFVcZWSzI3p
	 EgNzRfALdjq8NdZBrRH+BQkl8J2SrI1LqF/YhiMD8Xe1amCAI06UEAUOUmv08rdIeO
	 UwacA+ZCgxFXiL9N3VOTEKz863AEcQFIbcT2tEmvFBTGUhYm9+OthGP24mExZxfoim
	 jjhTyQ8X7dv+g==
Message-ID: <sashiko-outbox-293220@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] PCI: acpiphp: Hold bridge resumed during resource
 assignment
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christoph Loy" <loy.christoph@gmail.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261230183704.20702-5-loy.christoph@gmail.com>
References: <20261222111803.35010-1-loy.christoph@gmail.com>
 <20261230183704.20702-1-loy.christoph@gmail.com>
 <20261230183704.20702-5-loy.christoph@gmail.com>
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
Date: Wed, 30 Dec 2026 18:55:21 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] PCI: acpiphp: descendant bridges not held resumed during
  assignment
- [Low] PCI: acpiphp: inaccurate comment and commit message on
  pm_runtime_put()
- [Low] PCI: acpiphp: pm_runtime_get_sync() after pci_scan_bridge()
  allows bounce
--

commit 5df5f83955de0dec4e319cdff361f98f69c17773
Author: Christoph Loy <loy.christoph@gmail.com>

PCI: acpiphp: Hold bridge resumed during resource assignment

This commit wraps pcibios_resource_survey_bus() and
pci_assign_unassigned_bridge_resources() in acpiphp_native_scan_bridge()
with pm_runtime_get_sync() and pm_runtime_put() on the bridge device.

> diff --git a/drivers/pci/hotplug/acpiphp_glue.c b/drivers/pci/hotplug/acp=
iphp_glue.c
> index 92da652add170..36e00b211d2f2 100644
> --- a/drivers/pci/hotplug/acpiphp_glue.c
> +++ b/drivers/pci/hotplug/acpiphp_glue.c
> @@ -526,10 +526,18 @@ static void acpiphp_native_scan_bridge(struct pci_d=
ev *bridge)
>=20
>  		max =3D pci_scan_bridge(bus, dev, max, 1);
>  		if (dev->subordinate) {
> +			/*
> +			 * Keep dev resumed across the survey and assignment
> +			 * below: pci_scan_bridge() dropped its PM reference
> +			 * without marking dev busy, and bridge_d3 runtime
> +			 * suspend must not race the window programming.
> +			 */

[Severity: Low]
Is the claim in this comment and the commit message that
pci_scan_bridge() drops its PM reference without marking dev busy
accurate?

pm_runtime_put() calls __pm_runtime_idle(dev, RPM_GET_PUT | RPM_ASYNC),
which calls pm_runtime_mark_last_busy(dev) before dropping usage_count,
and rpm_idle() passes RPM_AUTO to rpm_suspend().

Holding a PM reference is still needed because nothing prevents runtime
suspend if autosuspend is disabled, autosuspend_delay_ms is 0, or the
delay expires before assignment finishes.

> +			pm_runtime_get_sync(&dev->dev);

[Severity: Low]
Can calling pm_runtime_get_sync(&dev->dev) after pci_scan_bridge()
trigger an unnecessary pm_wq wakeup or D3/D0 bounce?

pci_scan_bridge_extend() calls pm_runtime_put(&dev->dev) right before
returning.  When dev has no active children, usage_count drops to zero
and rpm_idle() queues RPM_REQ_IDLE on pm_wq, allowing dev to suspend to
D3 in this gap if autosuspend_delay_ms is 0 or autosuspend is disabled.

Moving pm_runtime_get_sync(&dev->dev) before pci_scan_bridge() and
pm_runtime_put(&dev->dev) after the dev->subordinate block avoids the
gap without extra resumes, since pci_scan_bridge_extend() already
resumes dev unconditionally.

>  			pcibios_resource_survey_bus(dev->subordinate);
>  			/* Assign the bridge itself, not just devices below it. */
>  			if (acpiphp_bridge_needs_assignment(dev))
>  				pci_assign_unassigned_bridge_resources(dev);
> +			pm_runtime_put(&dev->dev);

[Severity: Medium]
Can descendant bridges and already-added endpoints below
dev->subordinate still be runtime-suspended or racing
pci_pm_runtime_suspend() during survey and resource assignment?

pm_runtime_get_sync(&dev->dev) only pins dev and its ancestors; even
when dev resumes from D3cold, pci_resume_one() only queues an
asynchronous pm_request_resume() for subordinate devices without waiting
or holding a reference.

When dev is already configured, pass-1 pci_scan_bridge() returns early
without scanning dev->subordinate, so an already-added nested bridge
with bridge_d3 enabled and no active children can be in D3 or suspending
on pm_wq:

CPU0                                    kworker (pm_wq)
acpiphp_native_scan_bridge()
  pm_runtime_get_sync(&dev->dev)
  pci_assign_unassigned_bridge_resources(dev)
    ...
    pci_bridge_release_resources(child_br)
                                        pci_pm_runtime_suspend(child_br)
                                          pci_save_state(child_br)
      pci_setup_one_bridge_window(...)  <-- races suspend / D3cold

If round-1 allocation fails (for example, a new sibling does not fit in
dev's existing window), pci_prepare_next_assign_round() recurses into
nested bridges via pci_bus_release_bridge_resources() and writes their
window registers, and round 2 reprograms BARs on endpoints below them.

pcibios_resource_survey_bus(dev->subordinate) also recurses into nested
bridges and descendants without resuming them.  Config writes can be
dropped in D3cold or race with pci_save_state() into
saved_config_space[], leaving misconfigured windows or BARs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230183704.2070=
2-1-loy.christoph@gmail.com?part=3D4
