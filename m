Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859397;
	b=Z2oeCOw86wfi/R8g/jAbzbluYB6tZTpN3Nis0zTn3g0DLw0ZQDyKeCRoHMnQnAtYjnlk
	 HQ6pOjGGSTn5IxI0l+ZDOdkpokpF0uFyF9Jp4syjwEOC9hIkx4lYccX60cveOWKSUg7/y
	 LZ5XJmY9WfcU3YFvrzIzfPmAOY85iurjf9mH3WINmL6KR1mii6mUbmBkBA+U68/Ew+EEf
	 ToY+CI/0tqFyTIb6cgrQQpDGQZ0jE0xOj5AYNSWVgcGJLjvaUO+/dGNg5mJxlC7DexLLU
	 euc9Q62f5nqUfvDr2SFW29BVa0l6Ltc9GfucGdSty5DhVrSHZhJzBOi3Cl/G6U5OdPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859397;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nJcMvmgU26FaDbLlDq9Cr9Q6qq6IeroCo5Cf9+8r7Vc=;
	b=z/6CozZJ8HTn4NhjAW2EKGBAz4KlFID+qVdN1Vw5bBXMAsUlCIdB7iejvOgxbs01Vx1/
	 yJ3pWDAm/7p9aQiG26g8v0CkLchmo95oEZyzhvued6zZUUCcT0qboxrpnfo7rgTXRUSKL
	 YL/mgEzFlwywF7Ty84d+tFuouInGF4fxVe3rrISGaJPO1YzxzxmDJhFY1WBOW8zsVy6AR
	 0BgH121X13weynIX5xuruMQzt314o3BGUTP2gzJg964QJSCh4n4tOjYngbp7/vZVdJuto
	 jAoo/yfgZeQzlvcf6GYR+R8+05GydlfDPN8+G69BF1hkKke2N22JWrw1NGOJzMgtv/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PkEKuRZm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FC6B606A31A
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 13:23:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PkEKuRZm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B9041F000D9;
	Mon, 21 Dec 2026 13:23:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797859396;
	bh=nJcMvmgU26FaDbLlDq9Cr9Q6qq6IeroCo5Cf9+8r7Vc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PkEKuRZmtQEULScqcsuvbOE4pQVAuYLsbdV3A9B05PQ/X+CosZ0hT0YyXba7SiTDA
	 5RZinYySQWJnl3MdMXU3MqhBiC9AyovGOV6PKTwk2yRBSqbld6khycKQaoWaxmG+3n
	 B8P0xKQvtoc4ejombQongBq0nEjxwxABjwU5otFJmHmUinOGGVS7ljrYhwspj+v6qW
	 PthqIxUN3Wa9jIBFZ8b+t8suyZPUT8hqQMLMGUNtsOZdCOKF65IWkKs9/4EiS6DAN2
	 InlrE/fz0uPOsCaO2BIBxoWkZVJpYVa/zJe3zcXC7+yGczPllfx+ZE9ZvGneTEBc+k
	 Ya24onns+USVA==
Message-ID: <sashiko-outbox-281684@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI: pciehp: Fix deadlock between reset_lock and
 pci_rescan_remove_lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jia Zhu" <zhujia.zj@bytedance.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261221130417.85432-1-zhujia.zj@bytedance.com>
References: <20261221130417.85432-1-zhujia.zj@bytedance.com>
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
Date: Mon, 21 Dec 2026 13:23:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] PCI: pciehp: reset_lock drop lets bus reset race before
  pci_scan_slot()
--

commit 0b4dedd4f00870423971845a57a19e113f8c2503
Author: Jia Zhu <zhujia.zj@bytedance.com>

PCI: pciehp: Fix deadlock between reset_lock and pci_rescan_remove_lock

This patch releases ctrl->reset_lock before acquiring
pci_rescan_remove_lock in pciehp_configure_device() and
pciehp_unconfigure_device() to enforce a consistent lock ordering between
pci_rescan_remove_lock and ctrl->reset_lock.

> diff --git a/drivers/pci/hotplug/pciehp_pci.c b/drivers/pci/hotplug/pcieh=
p_pci.c
> index 65e50bee1a8c0..e3cbf66003656 100644
> --- a/drivers/pci/hotplug/pciehp_pci.c
> +++ b/drivers/pci/hotplug/pciehp_pci.c
> @@ -36,7 +36,14 @@ int pciehp_configure_device(struct controller *ctrl)
>  	struct pci_bus *parent =3D bridge->subordinate;
>  	int num, ret =3D 0;
> =20
> +	/*
> +	 * Release reset_lock before acquiring pci_rescan_remove_lock to
> +	 * maintain a consistent pci_rescan_remove_lock -> reset_lock order
> +	 * and avoid deadlocks with concurrent slot resets.
> +	 */
> +	up_read(&ctrl->reset_lock);
>  	pci_lock_rescan_remove();
> +	down_read_nested(&ctrl->reset_lock, ctrl->depth);
> =20
>  	dev =3D pci_get_slot(parent, PCI_DEVFN(0, 0));
>  	if (dev) {

[Severity: Medium]
Can dropping ctrl->reset_lock here allow a concurrent Secondary Bus Reset
to race between pciehp_check_link_status() and pci_scan_slot()?

board_added() runs pciehp_check_link_status() before calling
pciehp_configure_device(), waiting for the link and the 100ms Trhfa delay.
While ctrl->reset_lock is dropped and subordinate->devices is empty, a
concurrent pci_host_reset_root_port() can reset the link:

CPU0                              CPU1
----                              ----
board_added()
  pciehp_check_link_status()
  pciehp_configure_device()
    up_read(&ctrl->reset_lock)
                                  pci_host_reset_root_port()
                                    pci_lock_rescan_remove()
                                    pci_bus_error_reset()
                                      pciehp_reset_slot()
                                        down_write(&ctrl->reset_lock)
                                        pci_bridge_secondary_bus_reset()
    pci_lock_rescan_remove()
                                        pci_bridge_wait_for_secondary_bus()
                                          /* devices empty, returns 0 */
                                        up_write(&ctrl->reset_lock)
                                    pci_unlock_rescan_remove()
    down_read_nested(&ctrl->reset_lock, ...)
    pci_scan_slot()  <-- link down, returns 0

pci_bridge_wait_for_secondary_bus() skips waiting for Link Active and
Trhfa when subordinate->devices is empty, so pciehp_reset_slot() releases
reset_lock while the link is still down.

pci_scan_slot() then reads 0xffffffff from PCI_VENDOR_ID without retrying
and returns 0, causing board_added() to fail hot-add with -ENODEV and
power off the slot via set_slot_off().  Even if the link retrains in time,
probing before Trhfa completes leaves parent->cur_bus_speed stale.

Should pciehp_check_link_status() run after pci_lock_rescan_remove() and
down_read_nested(), or be re-run after re-acquiring ctrl->reset_lock?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221130417.8543=
2-1-zhujia.zj@bytedance.com?part=3D1
