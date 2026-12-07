Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796675902;
	b=yzORnKSAE91YIoTI8KNsvfIsKDHGbX2b+C6ObKzIc6prEeSJwIm6dvcqXdg5/vKfxr5U
	 g1aOsbwlkOk+Ny6PI+6QjH1bInvWir8ITSmt5bF2slGm10FfKB2FFJurLOHNFzTs0RVnr
	 Q0pl/SWtRydHztT178m/vy8ifAVxE3MwKlKoPzxMLZTefjGWww0gEp29mAv8A7x7nc+Q+
	 1c/cViT4RIdEoHmUzjA2BBCKlp80fvP6PjWH2z/bsCA8gyN6PeJKC0Fmm4IlUUfqDuw+a
	 nuqUnUxQwz9ruCm7sj2iKaSRQXciq4amYXI7zytjQXaCbb+vq3WOCPDHpTg9YANtK3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675902;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=RFY3TJnnjolnFPONIHGY9FaolxoO/AeK6QvjnbPOzRw=;
	b=GrqOq6fMHxPGXVWjOSFzV4DaEpWlGB051P0CUSWvqCP1PANwIC/wxojmtsU2d27/9XXa
	 Q84IPa7oNK97QYegXVJbV4/OnJBGaiZBZZwMbc2s3ElYzn5H1fFJ4CukKicjIsehOwy6X
	 pCgIjMz+jvApvWl6xkQQu7btFwqBZqHlOHtWpyuVQwJYVjfBrszZJgvrgyt+q634vEvpW
	 /l8hZLc8B9rv7LHHh+1Sa5FWlQ0iz/peeiKxXBefb3PZAPxQUZ070jyWhre3AujFIqsrs
	 Gr/7bYL8AE51d3G9cN9dsEYuYBl0/HfZPcOegusydK9BZieCTp1OCZwJ5q068F6rjvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fWb0q0Hv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA98B606A33C
	for <linux-pci@vger.kernel.org>; Mon,  7 Dec 2026 20:38:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fWb0q0Hv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 940241F0093B;
	Mon,  7 Dec 2026 20:38:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796675901;
	bh=RFY3TJnnjolnFPONIHGY9FaolxoO/AeK6QvjnbPOzRw=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=fWb0q0Hv0kJBmjk8b1UcqOUyPWRDG32vZ7vLP7Rf7YJPEMCQmH9tiDULLFQEPNyVr
	 665uExPeAzNoRSHoOrLHtZNgWu/zg8k9Ekr+GMoHRMpcFchAhRjIqzfnkKnh2BWzZm
	 SpySLB1j3Q5EMCjlB8VBSZULtccI2P4/iKlI4We3hGrLHxCpJCydMTZxTILUJTibX0
	 4ba44amKah7tivt6rFN8bIlc1mXb3oFOBMUAZY/2m8E3NTCLWZ9anG7PA8Gxy1CwL/
	 69dYwb/KSepRCFEHqxNHobScYXJkvJGaA5z57rJQDjwT443PhHKD7snNwPuGRRgoaq
	 pmGE0U65AdZsA==
Message-ID: <sashiko-outbox-255044@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] pcie: increase link retraining timeout
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aristeu Rozanski" <aris@redhat.com>, linux-pci@vger.kernel.org
In-Reply-To: <69d2946e-3821-4729-98fa-28cca3012763@work>
References: <69d2946e-3821-4729-98fa-28cca3012763@work>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 20:38:21 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] PCI: missing Signed-off-by trailer for Co-developed-by
  co-author
- [Medium] PCI: narrow 1200 ms timeout margin above 1150 ms BCM57414
  average
- [Medium] PCI: unconditional 200 ms sleep increase when
  link_active_reporting is false
- [Low] PCI: inaccurate commit message references and missing Fixes
  trailer
- [Low] PCI: stale hardcoded 1000 ms timeout logs in DPC and pci.c
  comment
--

commit 593ce46d9a84867db32533a51be865c2b3e16c50
Author: Aristeu Rozanski <aris@redhat.com>

> pcie: increase link retraining timeout
>
> When DLLLA polling was added to pcie_retrain_link() in 680e9c47a2293,
> the algorithm was similar but not exactly the same: in the
> pcie_wait_for_link_delay(), the loop would run exactly a hundred times
> with a 10ms delay. That effectively took longer than 1000ms because it
> didn't account for everything else in the loop. The pcie_retrain_link()
> on the other hand uses time_after() to determine when to stop, which
> will take in account everything, along with faster polling (less chance
> to get a ~10ms round up).
>
> This slight reduction of time retraining the link affects Broadcom
> BCM57414 (OCP 3.0) cards after hotplug. On our tests, it uses ~1150ms
> average total to initialize, which isn't enough anymore with exact
> 1000ms.
>
> This patch bumps the timeout to 1200ms to compensate the loss.
>
> Cc: Bjorn Helgaas <bhelgaas@google.com>
> Cc: Maciej W. Rozycki <macro@orcam.me.uk>
> Cc: Michal Tesar <mtesar@redhat.com>
> Co-developed-by: Michal Tesar <mtesar@redhat.com>
> Signed-off-by: Aristeu Rozanski <aris@redhat.com>

[Severity: High]
Co-developed-by: Michal Tesar <mtesar@redhat.com> is not followed by a
matching Signed-off-by: trailer.  Per
Documentation/process/submitting-patches.rst, every Co-developed-by:
denotes authorship and must be immediately followed by the co-author's
Signed-off-by:.

[Severity: Low]
Commit 680e9c47a229 ("PCI: Add support for polling DLLLA to
pcie_retrain_link()") did not modify pcie_wait_for_link_delay().  The
100-iteration msleep(10) loop was replaced by commit 7604bc294c19 ("PCI:
Use pcie_wait_for_link_status() in pcie_wait_for_link_delay()").  Should
this cite 7604bc294c19 and include:

  Fixes: 7604bc294c19 ("PCI: Use pcie_wait_for_link_status() in pcie_wait_f=
or_link_delay()")

Also, the polling loop lives in pcie_wait_for_link_status() and checks
time_before() rather than time_after() in pcie_retrain_link(), and hotplug
reaches it via pciehp_check_link_status() -> pcie_wait_for_link() ->
pcie_wait_for_link_delay().

The changelog could also note the effect on ports without
link_active_reporting and on pcie_retrain_link(), and use the standard
PCI: subject prefix.

> diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
> index 202c52c0a83b5..b0b4f73c96ff4 100644
> --- a/drivers/pci/pci.h
> +++ b/drivers/pci/pci.h
> @@ -22,7 +22,7 @@ struct pcie_tlp_log;
> =20
>  #define PCI_VSEC_ID_INTEL_TBT	0x1234	/* Thunderbolt */
> =20
> -#define PCIE_LINK_RETRAIN_TIMEOUT_MS	1000
> +#define PCIE_LINK_RETRAIN_TIMEOUT_MS	1200
> =20
>  /*
>   * Power stable to PERST# inactive.

[Severity: Medium]
Is 1200 ms enough headroom above the ~1150 ms average initialization time
for Broadcom BCM57414 cards?

A 50 ms margin above the mean without a measured worst-case maximum can
still leave cards unenumerated on slower hotplug runs.  The previous
100-iteration msleep(10) loop waited ~1600 ms at HZ=3D250 and ~2000 ms at
HZ=3D100, so 1200 ms does not restore that window across CONFIG_HZ settings.

pcie_wait_for_link_status() also exits after msleep(1) without a final
PCI_EXP_LNKSTA read once end_jiffies expires, which further erodes the
50 ms margin under tick quantization or scheduling jitter.

[Severity: Medium]
Does raising PCIE_LINK_RETRAIN_TIMEOUT_MS globally add an unintended
200 ms unconditional sleep on bridges without link_active_reporting?

When !pdev->link_active_reporting, pcie_wait_for_link_delay() sleeps
unconditionally for PCIE_LINK_RETRAIN_TIMEOUT_MS + delay.  On D3cold
resume via pci_bridge_wait_for_secondary_bus(), this adds 200 ms per
bridge across > 5.0 GT/s hierarchies without link active reporting.

It also adds up to 400 ms to failed pcie_retrain_link() calls, which
invoke pcie_wait_for_link_status() twice.

[Severity: Low]
Should the hardcoded 1000 ms messages in DPC and the comment in
pcie_wait_for_link_delay() also be updated?

dpc_reset_link() and dpc_handle_surprise_removal() in
drivers/pci/pcie/dpc.c log "Data Link Layer Link Active not cleared in
1000 msec" on pcie_wait_for_link() failure and could format
PCIE_LINK_RETRAIN_TIMEOUT_MS instead.

The comment above msleep(PCIE_LINK_RETRAIN_TIMEOUT_MS + delay) in
drivers/pci/pci.c:pcie_wait_for_link_delay() also still states 1000 ms.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/69d2946e-3821-4729-=
98fa-28cca3012763@work?part=3D1
