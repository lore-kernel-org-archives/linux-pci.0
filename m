Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602317;
	b=VCjOsRQYmnYcXq5tzolSJXfCGoUgxsObVCpgQitNpWocvbHz18TDgBYqXVqkWV0OviPt
	 siefV1tdjz1wmpCoFZ+4Qmys3BAaAbYfKXsEsKU5tfWntrXXQ591l4H00vdbLTUamveNn
	 NYkYTQZkuViW0dz6YRBzCdhRsbVphSZLxXSA98FNcKPrbOvGtrSwrazBPzOMJXVAc/zlh
	 8+nhwB0m/LWjQY3qjMbXxwxma4oVHQYEJwclXUrk5AEnKx+Y+lJwQf1TKxG21HjLyqD6K
	 s9+fVpaAi//319DhD1cFVHRlz9EiwRYRVJNdaEFRBq4MewJNCMMXIDLlxJvyD2m0p/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602317;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nzQv5Yo4vo6jYqQcx232XT7jP85DufhKq/SLOa/WcWo=;
	b=IIM6X6cQuJjayh8jReHIyXAqTeIOqHwr6vhx8KA8awr2U6/ogJrgDoTTzQrOqJrrauEf
	 GoV94n3tPnGu3hM+eKfNw8+DHghcUEk+/sqS5vu+0wEO8UbeTGebGe+eAEHy/6A01DQ3P
	 ycDYnzCJ24tSYUtF8UIYPwNlf2JNKWRVgnn7ulEpAh1Hmln147YFA3a3j2+WT1C6WUGIW
	 CawaNHQb/n5DbfiBQtTv6yh7xDPnsloME7BS4k7a+llBe877kkNJKWL9zjnw4tifSfTVx
	 MTEaxjJrc0bfc4pTxOqhbjBXERMjXjui93awdLE112SppHThq+NeqODmHzUQXVxLEyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E29oRjqf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5192D606A32D
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 13:58:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E29oRjqf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA3A81F000DB;
	Fri, 18 Dec 2026 13:58:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797602316;
	bh=nzQv5Yo4vo6jYqQcx232XT7jP85DufhKq/SLOa/WcWo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E29oRjqfnO1NPV15tXkX/O8QQ2nX+AeALNlZu03pbBUniYjXYMQi7GnC+xjvNvYFj
	 dFt/wc3eXCnJLT5ve4hx2s2twC5/7BTNLIWza9LrVcdv04InftlrjEm571WLjEtXY2
	 7l4kluZw/b8RKS9vetzQcJiQIsNmLVYQXwdutK5TClJSfEqSNXZZr3ZDhMfWVUkjcu
	 ETfPiqzjVlqPXAFkmD7V/URcX77nse6NZcRSQmK8p/Z0LD4SSNeGnQBtk4b9PgTy3T
	 ODklFD8KGCHtNSoKtG52oGGJRI/omgB3ZkRoshOtthT0xSUMzaIy96muCfGVTsuny1
	 32F+jbPax7hIA==
Message-ID: <sashiko-outbox-277827@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] PCI: pciehp: Remove devices below a slot whose
 power control reads off
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fernand Sieber" <sieberf@amazon.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261218134501.3198-3-sieberf@amazon.com>
References: <20261218134501.3198-1-sieberf@amazon.com>
 <20261218134501.3198-3-sieberf@amazon.com>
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
Date: Fri, 18 Dec 2026 13:58:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] PCI: pciehp: AB-BA deadlock on unresponsive downstream port
  disable
--

commit 2aaa8e1c8afe9b478dd97e0cbfdcf2cd41161b03
Author: Fernand Sieber <sieberf@amazon.com>

PCI: pciehp: Remove devices below a slot whose power control reads off

This commit changes __pciehp_disable_slot() so that when Power Controller
Control reads off, it checks whether devices are still present on the
subordinate bus before returning -EINVAL, allowing remove_board() to
unconfigure them.

Link: https://lore.kernel.org/all/20261217131140.84093-1-sieberf@amazon.com/

> diff --git a/drivers/pci/hotplug/pciehp_ctrl.c b/drivers/pci/hotplug/pcie=
hp_ctrl.c
> index 7805f697a02ce..566759f220476 100644
> --- a/drivers/pci/hotplug/pciehp_ctrl.c
> +++ b/drivers/pci/hotplug/pciehp_ctrl.c
> @@ -360,14 +360,26 @@ static int pciehp_enable_slot(struct controller *ct=
rl)
> =20
>  static int __pciehp_disable_slot(struct controller *ctrl, bool safe_remo=
val)
>  {
> +	struct pci_bus *parent =3D ctrl->pcie->port->subordinate;
>  	u8 getstatus =3D 0;
> +	bool empty;
> =20
>  	if (POWER_CTRL(ctrl)) {
>  		pciehp_get_power_status(ctrl, &getstatus);
>  		if (!getstatus) {
> -			ctrl_info(ctrl, "Slot(%s): Already disabled\n",
> -				  slot_name(ctrl));
> -			return -EINVAL;
> +			/*
> +			 * Power Controller Control only reflects the last
> +			 * write, so devices may still be enumerated below a
> +			 * slot that reads off.  Remove them nonetheless.
> +			 */
> +			down_read(&pci_bus_sem);
> +			empty =3D list_empty(&parent->devices);
> +			up_read(&pci_bus_sem);
> +			if (empty) {
> +				ctrl_info(ctrl, "Slot(%s): Already disabled\n",
> +					  slot_name(ctrl));
> +				return -EINVAL;
> +			}
>  		}
>  	}

[Severity: Medium]
Can letting an unresponsive downstream port (reading 0xffff) proceed into
remove_board() trigger an ABBA deadlock on pci_rescan_remove_lock during
nested hotplug removal?

In a nested hierarchy (upstream bridge U -> downstream hotplug port D with
POWER_CTRL -> child E), U's removal can race with D's pciehp_ist handling a
disable event while config reads to D return 0xffff before
pci_dev_set_disconnected(D) runs.

pciehp_get_power_status() decodes 0xffff as power off, which previously
returned -EINVAL so pciehp_ist exited cleanly.  Because E stays on
bus->devices until pci_destroy_dev() runs after pci_stop_bus_device(D), emp=
ty
is now false and pciehp_ist enters remove_board() while U holds the lock:

CPU0 (upstream removal)         CPU1 (downstream pciehp_ist)
-----------------------         ----------------------------
pci_lock_rescan_remove()
  pci_stop_bus_device(D)
    pci_stop_dev(D)
      pciehp_remove(D)
                                __pciehp_disable_slot(ctrl_D)
                                  pciehp_get_power_status() /* 0xffff -> 0 =
*/
                                  list_empty(&parent->devices) /* false */
                                  remove_board()
                                    pciehp_unconfigure_device()
                                      pci_lock_rescan_remove()  <-- blocks
        pcie_shutdown_notification()
          free_irq()  <-- waits for CPU1

Both threads wedge permanently with pci_rescan_remove_lock held, blocking a=
ll
subsequent PCI hotplug, rescan, and removal operations system-wide.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218134501.3198=
-1-sieberf@amazon.com?part=3D2
