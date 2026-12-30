Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798625964;
	b=lK9+8wnK3+2aS1oxOAswxmSE5by11tndMkwTXU6f8F/nvrAv11rP5kJG2WN1c/Qz8D/3
	 mFbYuVkpoI1kQAhRNZFmExCSoKYnOCdYaaRE5lxx3W6wGv2sYFinGaI9y8yfygmkrkpV1
	 jB1KQHwJ1AnWgTN1yZ5/HvUtDlHNAmUB0w//cNnEHooVNb/73Dvjt2nbN8c7DP8zAS+/N
	 Y1R4trERlwyTmoPyl5ZT5j/dQHM/kuaJwn22B5TiyhBtZLdSZZVzoMYLn9xVdb/lnp9zg
	 P8wHsaBU3BHOEfvWbpZpTv1wSp8sx3u0ZA6+82YHV7Ie2kSUNisZE0CJ+d00+DJp9kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798625964;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uakSwTiz9HbdqfO+NCLTqAp9+kVugk3XrwSDPo1fupQ=;
	b=qmNyrJW8RSpJ7bc4JP7f7Z2a/lEN+XvzB4q+/sQwAFyTQtOkWj+7uoYAXYOQQd+iMF19
	 h6mBSxVBAYATR0cWraa5Y2XvBvV21NfaF8agpw0pUjaQW2OPrqy9GeksAuXTnUx6ku37o
	 eYRmWQV+8e+lzlS2YURXg8zm+n0qM+fkzsgg23WFghmSLpWnmhd4I0GY8FRnidk+WTr4+
	 7SZsgKp3Yqz+IDXxUDVohUrO7WdIQ/sdX4uUWra2FmImg8PgMVKemYzp2ye1kwucXugRm
	 l0z2UiXgE8FWcmLY9SAMzU7bP6XoL2TIMbu42Oxa/qchfHh2cVhEtKZqTYjJFxEOyMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NlEOBSWO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55AE6606A688
	for <linux-pci@vger.kernel.org>; Wed, 30 Dec 2026 10:19:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NlEOBSWO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C79991F000DC;
	Wed, 30 Dec 2026 10:19:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798625963;
	bh=uakSwTiz9HbdqfO+NCLTqAp9+kVugk3XrwSDPo1fupQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NlEOBSWO+UCOSZ4CaJ4N1xIKHcpsOTwQQqBuUkNwoFJsUUtdjdcAjtjYM9bltl5Sp
	 WaesnkWvodP6eP6WxdNv5xGvDxAPUh4wt77mL10yYOoDHDWpXz0fZzSC2UsCVF9JHk
	 nqGxd8R2aK46v6J3sPdMLMqpvYl4GgJI3n5lVK4NmfcODEkfOp/FOrjbY03dYqNLg9
	 wWJ7aXy7cKIciXH7EUmQQXefuvolfh1KZ1fUadpdkO273xy6TmrU1DkLnct+DRyRv8
	 Z6/5/mT17BjaOXZzOeSQ3DErMz9TE5n5vS7c6IaVGOUbaG0smCUqW4QD937X9krRZX
	 mtsKH9FtwcbUw==
Message-ID: <sashiko-outbox-292683@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] nvme-pci: tear down controller on
 pci_channel_io_perm_failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Diangang Li" <diangangli@gmail.com>
Cc: linux-nvme@lists.infradead.org, linux-pci@vger.kernel.org
In-Reply-To: <20261230100616.927035-1-diangangli@gmail.com>
References: <20261230100616.927035-1-diangangli@gmail.com>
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
Date: Wed, 30 Dec 2026 10:19:23 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] nvme-pci: permanent failure teardown leaves multipath
  requeue_list bios hung
- [Medium] nvme-pci: pci_channel_offline() check skips teardown in
  nvme_error_detected()
--

commit c46bae0e32883c810f811357222e64ccc725e583
Author: Diangang Li <lidiangang@bytedance.com>

nvme-pci: tear down controller on pci_channel_io_perm_failure

This commit updates nvme_error_detected() to transition the controller
through NVME_CTRL_DELETING to NVME_CTRL_DEAD and queue ctrl.reset_work
on pci_channel_io_perm_failure when the PCI channel is offline.  It also
updates nvme_reset_work() to jump directly to teardown without reset
failure warnings when the controller is already NVME_CTRL_DEAD.

> diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
> index d594160b14e51..9599f0c6384ca 100644
> --- a/drivers/nvme/host/pci.c
> +++ b/drivers/nvme/host/pci.c

[ ... ]

> @@ -3753,6 +3756,7 @@ static void nvme_reset_work(struct work_struct *wor=
k)
>  	dev_warn(dev->ctrl.device, "Disabling device after reset failure: %d\n",
>  		 result);
>  	nvme_change_ctrl_state(&dev->ctrl, NVME_CTRL_DELETING);
> + out_dead:
>  	nvme_dev_disable(dev, true);
>  	nvme_sync_queues(&dev->ctrl);
>  	nvme_mark_namespaces_dead(&dev->ctrl);

[Severity: High]
Does this teardown path leave multipath bios stranded on
head->requeue_list?

When pci_channel_io_frozen moves the controller to NVME_CTRL_RESETTING,
nvme_available_path() still returns true for NVME_CTRL_RESETTING, so
failed-over and newly submitted bios with no other live path are queued
onto head->requeue_list in nvme_ns_head_submit_bio().

On pci_channel_io_perm_failure, nvme_change_ctrl_state() only calls
nvme_kick_requeue_lists() on transitions to NVME_CTRL_LIVE, and
nvme_mark_namespaces_dead() only marks per-path ns->disk instances dead.

Because nvme_remove() does not run here, bios on head->requeue_list hang
indefinitely.  Clearing controller paths or synchronizing head->srcu and
kicking head->requeue_work after marking the controller dead would drain
and fail them.

[ ... ]

> @@ -4350,8 +4354,13 @@ static pci_ers_result_t nvme_error_detected(struct=
 pci_dev *pdev,
>  		nvme_dev_disable(dev, false);
>  		return PCI_ERS_RESULT_NEED_RESET;
>  	case pci_channel_io_perm_failure:
> +		if (!pci_channel_offline(pdev))
> +			return PCI_ERS_RESULT_DISCONNECT;
>  		dev_warn(dev->ctrl.device,
>  			"failure state error detected, request disconnect\n");
> +		nvme_change_ctrl_state(&dev->ctrl, NVME_CTRL_DELETING);
> +		if (nvme_change_ctrl_state(&dev->ctrl, NVME_CTRL_DEAD))
> +			queue_work(nvme_reset_wq, &dev->ctrl.reset_work);
>  		return PCI_ERS_RESULT_DISCONNECT;
>  	}
>  	return PCI_ERS_RESULT_NEED_RESET;

[Severity: Medium]
Can pci_channel_offline(pdev) be false here even after a prior
pci_channel_io_frozen?

In Xen PCI passthrough, pcifront_common_process() in
drivers/pci/xen-pcifront.c forwards both pci_channel_io_frozen and
pci_channel_io_perm_failure to ->error_detected() without updating
pcidev->error_state.

When Dom0 recovery fails, this early return skips the disconnect warning
and teardown, leaving the guest controller hung in NVME_CTRL_RESETTING
with frozen queues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230100616.9270=
35-1-diangangli@gmail.com?part=3D1
