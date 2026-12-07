Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650617;
	b=Q8vlfHU/peuX1r5SS39undlodqWDGLqPMXCJPUOiahOh06aJqOH+bR2ow2uvD6pwYvPb
	 BP6jPbeREVRiC1yTCPS4SDaHuKu0NVwlBK97QA5SUQafLYMf8L4hevyeSRYPGiBLyvKgf
	 vkNuBk54Sr8HJQwvkTnBD/CvakA9liPVycSGwLs+Ylt4BkgdCuKTvl10u7zJRKYjjl5vd
	 qkcJnkfojQ2emKGHm50D+IZtVfPh8sgV0uhP9XyxSJB5Sis17V3RRLFASqkJCe7Ma4dVc
	 cFA0UEsI86ni+arvry2IbSDlEmzGt/4++ZLD1lNx9r4prS3CdBtGmYifmrJTHwNuGMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650617;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=M/kWE7uQOKbSfEPGsS1ua5CAmn3AfE0FAaAY5EPPiok=;
	b=vUuNHLYjfgt0UKjK2alJV0tx9WZAZDiohX/hRMaQT0BIHX1bTz+G0pMayVpQFSwyh3ki
	 e2EXP77v9c3Nbp6VNTxjdruQDtruA5zp5NsO9Xi5ojYffYOuSOaP9uMmNfViEZj3fH+21
	 2pgE72yNEmntIt5gpyRQer6KegUUeCd3atkccmgYLKmonF0jrSmntD6e5xaFh+uP+nHkG
	 xZ+j6JFCvubMjQtyAht9dhnpIp9Mpem+MTpa0lkfM0+97rtfY/B19zUXip8sBKTBR1iu/
	 RwQLrVlhR6iQa5L4iMMB8oAH2C+FMm9ewofQVkqAVKEnIvMpigMzmWHXUDhwGX/ORlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BzGz8lvL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4EC1606A31D
	for <linux-pci@vger.kernel.org>; Mon,  7 Dec 2026 13:36:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BzGz8lvL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 356F71F0093B;
	Mon,  7 Dec 2026 13:36:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796650617;
	bh=M/kWE7uQOKbSfEPGsS1ua5CAmn3AfE0FAaAY5EPPiok=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=BzGz8lvLfxYCF5WwxU2qJaShhusKyKSPEtvX7Covy1ByS83IgcjrO1sW6jbHET/+V
	 F+T1CQY9KZdxqSyjroeCMxBZqYZnV/JsW5OwzQNLcjhB57sL1msf9gEG3ySHkXICmL
	 XUAstUrGppwLq5ItkrMi2B7wiybU+ZUgknAhMiuPP2vcsG+wd6zyX4iIo5XUAEOHJF
	 NlyY5RKn0LrWMxNsw5DDSpUL92uIs5UUIYT2ig3aI+w1y124sVrs1ZxiAkokalV6Pe
	 ZYoe7kEeRovlR+KaLap3JJMHkTLmJppCzUZYWOekJ39luxeYkAnaqyqZVkXKHII1Rf
	 fGdoObkeZPkmw==
Message-ID: <sashiko-outbox-254146@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] PCI: Lock devices for pci_try_reset_bus() from a
 topology snapshot
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhang Hongtao" <zhanghongtao35@huawei.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261207125723.155345-3-zhanghongtao35@huawei.com>
References: <20260821021626.1874602-1-zhanghongtao35@huawei.com>
 <20261207125723.155345-1-zhanghongtao35@huawei.com>
 <20261207125723.155345-3-zhanghongtao35@huawei.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 13:36:56 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] pci: Fixes tag cites 090a3c5322e9 instead of 61cf16d8bd38
- [Low] pci: commit message misstates post-snapshot save/restore
  behavior
--

commit 743a58be9a33adac448433e1b942d9b154e268db
Author: Zhang Hongtao <zhanghongtao35@huawei.com>

> PCI: Lock devices for pci_try_reset_bus() from a topology snapshot
>
> pci_try_reset_bus() locks with __pci_bus_trylock() and unlocks with
> __pci_bus_unlock(), again two independent walks with the reset in
> between, so a device that pci_destroy_dev() removes from bus->devices
> meanwhile keeps the lock pci_try_reset_bus() took.  Unlike
> pci_bus_reset(), this needs no error recovery to be reached: the
> reset_subordinate sysfs attribute and pci_reset_bus(), used by VFIO,
> mlx5 fw_reset, r8169 and lpfc, all get here.
>
> It can also leak locks without resetting anything.  On contention
> __pci_bus_trylock() unwinds with list_for_each_entry_continue_reverse(),
> which assumes bus->devices still looks the way it did while locking; a
> device removed meanwhile is skipped there too, so the devices already
> locked stay locked even though pci_try_reset_bus() returns -EAGAIN.
>
> Lock from the snapshot instead, so unwinding releases just the prefix
> counted by nr_locked, and do the resettable check in the same
> pci_bus_sem region as the snapshot.  Filling the snapshot can fail with
> -ENOMEM, which is returned without resetting; callers already treat a
> failed reset as an error.
>
> pci_bus_save_and_disable_locked() and pci_bus_restore_locked() still walk
> bus->devices, so a device added or removed after the snapshot is still
> reset without its state being saved and restored.

[Severity: Low]
Is this description of post-snapshot additions and removals accurate?

Because those helpers walk live bus->devices, a device added after the
snapshot is actually saved and restored without device_lock() or
pci_cfg_access_lock() held, rather than being skipped.

A device removed concurrently via pci_destroy_dev() can also have its
bus_list poisoned with LIST_POISON1 during those unlocked walks.

> Fixes: 090a3c5322e9 ("PCI: Add pci_reset_slot() and pci_reset_bus()")
> Signed-off-by: Zhang Hongtao <zhanghongtao35@huawei.com>

[Severity: Low]
Commit 090a3c5322e9 ("PCI: Add pci_reset_slot() and pci_reset_bus()")
only added the blocking pci_bus_lock() and pci_reset_bus() paths, not
pci_try_reset_bus() or pci_bus_trylock().  Should this instead be:

  Fixes: 61cf16d8bd38 ("PCI: Add pci_try_reset_function(), pci_try_reset_sl=
ot(), pci_try_reset_bus()")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207125723.1553=
45-1-zhanghongtao35@huawei.com?part=3D2
