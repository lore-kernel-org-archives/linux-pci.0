Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980701;
	b=2xoCmxJy47bZg+gAspea7tdmj7wmPwys/NuVjVI9fikuFO8kKTgAdvjQTidQgEdupw4L
	 iI/+f+N7k7eUTmc49obU9/lJvOPVOUe9e3ubrpTU/mwKqT8rl6wy9OAqvHr/RqQOK/eQ5
	 S64zFPoZ2wcAFlkxkVrFVzd7xpol4BfVAdosH2Inxz5+9NebDLJuqzKdTzH9o5+oyTGw7
	 DFd3iEnrTM1SpcRDwvfrKF9dhV37RIsGIMREi9bDCWHZHCHk0Jm9+lPKy8OtRFr2vT9fG
	 wQyjbvdobZQZJyDW4sEBMpxnH35fOic+4rVSFOCawb/ygfTsbSURXy0u8n8R2FYwbIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980701;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/R+pSXz/M4XSzRRIPQi8qFVrrVVMSJihemJHTx1abjc=;
	b=aHn1jCE7C6esPD4lFaqMtjjtwVUoblHHDb47ZCusGyVlxriyw19TNlEqUjW5yrqcT1C1
	 HMZbxTzKJD8ODMqg6272juJ00fEasbX+r0T51gl9HEsxjZ+NRzmNyfQ8UPHy6QvD/A2S9
	 w+/HpbFyqNjVAPoHPUKk8vhZi//wjo5I9LOIh8+TMv7tIOpBRnHnz+KmKtUYHGUmPvOFV
	 xPqdyYZ+RlPdhy2jMxLHIxtjiJTHEmRu9mYGNC50bCo66clQybxCTlbfHiuHuIAkvgp9r
	 LfApnH5y9qNi91ydPiQI9Mnu8cv/27z0wLZI3kPCp8CcPKCDjcJauz+ajAbXLvLfGjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AVIoVGHA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C558606A32D
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 09:18:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AVIoVGHA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 231FB1F0092B;
	Fri, 11 Dec 2026 09:18:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796980701;
	bh=/R+pSXz/M4XSzRRIPQi8qFVrrVVMSJihemJHTx1abjc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=AVIoVGHAicLoVIGtAqhwmsUiv5n2yG7lACAEcjCQ9zqtQ2T5EDG/b6E/GHf0fF2f3
	 q9DonxyUVodb0z/JdaeBUTjm3IhhJswNBkCKtLEnBRYAcu2uLGhA/XBvkyhpVMXSYj
	 M8SK6CpI556eDLMG/npFd4dhRjFv3bj1xoxcZ74bpDdp7c2sk6VnpkiV8XwtdP/oZW
	 NX1tub+4RYTEk5RhRFLXOPmCS7KIo3tlSFY074bFBjTuiZk5KKQWC8YumdNiI/uMXg
	 Pfsh+ii1LV0rfVKXVSXlrDEGvV7zvTe843BbMbbsvgg8sTdDXtHVKJBYCedsNfIh6G
	 NSf9fWSRyZd+Q==
Message-ID: <sashiko-outbox-262987@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI/IOV: export pci_vf_drivers_autoprobe()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Emily Deng" <Emily.Deng@amd.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261211085901.1051266-1-Emily.Deng@amd.com>
References: <20261211085901.1051266-1-Emily.Deng@amd.com>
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
Date: Fri, 11 Dec 2026 09:18:20 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] PCI/IOV: exporting pci_vf_drivers_autoprobe() breaks
  userspace policy lifecycle
- [Medium] PCI/IOV: unlocked drivers_autoprobe race in
  pci_vf_drivers_autoprobe()
- [Low] PCI/IOV: export of pci_vf_drivers_autoprobe() has no in-tree
  modular caller
--

commit 8d832a960b98b59961b31423735d0f6d3d340b00
Author: Emily Deng <Emily.Deng@amd.com>

PCI/IOV: export pci_vf_drivers_autoprobe()

This commit exports pci_vf_drivers_autoprobe() via EXPORT_SYMBOL_GPL() so
modular PF drivers can toggle the per-PF drivers_autoprobe flag before
calling pci_enable_sriov().

> diff --git a/drivers/pci/iov.c b/drivers/pci/iov.c
> index 9185934a900f2..8286aee67a32a 100644
> --- a/drivers/pci/iov.c
> +++ b/drivers/pci/iov.c
> @@ -1108,6 +1108,7 @@ void pci_vf_drivers_autoprobe(struct pci_dev *dev, =
bool auto_probe)
>  	if (dev->is_physfn)
>  		dev->sriov->drivers_autoprobe =3D auto_probe;
>  }
> +EXPORT_SYMBOL_GPL(pci_vf_drivers_autoprobe);

[Severity: Low]
Is there an in-tree modular caller for pci_vf_drivers_autoprobe()?

The only in-tree callers are pseries_pci_sriov_enable() and
pseries_pcibios_sriov_disable() in arch/powerpc/platforms/pseries/pci.c,
which is unconditionally built into vmlinux via obj-y.  Exporting the
symbol without an in-tree modular user expands the module ABI surface
unnecessarily (and is stripped under CONFIG_TRIM_UNUSED_KSYMS).

[Severity: Medium]
Does exporting pci_vf_drivers_autoprobe() break the userspace policy
lifecycle of sriov_drivers_autoprobe?

Documentation/ABI/testing/sysfs-bus-pci defines sriov_drivers_autoprobe
as a userspace-controlled attribute defaulting to 1.  However,
pci_vf_drivers_autoprobe() has no getter or driver-scoped override, and
pci_iov_remove() does not reset drivers_autoprobe on PF driver detach.

A PF driver that clears the flag before pci_enable_sriov() therefore
either leaves sriov_drivers_autoprobe stuck at 0 after unbind, or
unconditionally restores true on teardown and clobbers a 0 configured by
userspace.

On PowerPC pseries, pseries_pcibios_sriov_disable() also unconditionally
calls pci_vf_drivers_autoprobe(pdev, true), conflicting with a PF driver
managing the same flag across enable/disable cycles.  A driver-scoped
override separate from the userspace flag would avoid this conflict.

[Severity: Medium]
Can concurrent sysfs writes to sriov_drivers_autoprobe still race with
pci_vf_drivers_autoprobe() and cause host VF drivers to bind?

Neither pci_vf_drivers_autoprobe() nor sriov_drivers_autoprobe_store()
holds device_lock(&pdev->dev), leaving a 100 ms msleep(100) window in
sriov_enable() before VFs are probed:

CPU0                              CPU1
pf_driver_enable()
  pci_vf_drivers_autoprobe(..., false)
  pci_enable_sriov()
    sriov_enable()
      msleep(100)
                                  sriov_drivers_autoprobe_store()
                                    pdev->sriov->drivers_autoprobe =3D true
      sriov_add_vfs()
        ...
          pci_device_can_probe()  <-- sees true, host VF driver binds

In addition, pci_device_can_probe() is checked during probe rather than
in pci_bus_match(), so for VF drivers using asynchronous probing
(__device_attach_async_helper()), restoring drivers_autoprobe to true
after pci_enable_sriov() returns can still allow pending async VF probes
to bind.

Unlike pci_sriov_set_totalvfs(), the newly exported function also
documents no locking requirements for callers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211085901.1051=
266-1-Emily.Deng@amd.com?part=3D1
