Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798632467;
	b=rabtwVSsKrciR9nTD51QMioBhcAXz6W0rJTQaNcEDXFVvGQ+xxnB54lfwVXuqLYlKd6S
	 y3THe/OEOHPH+H8HuVKSWEEH2woOQ/r690ivet4iJQrIAyCFvN0lJCB6LVkY5lqPW4ERr
	 kYVHGopbaJk+XCUhRJvqA/Ipm94qh7/HU9AwDxF9E0YlhHOXayTF+yL6EfEaTY2P/NRx6
	 vydKUv+znx/gYpu0jOBGbSKEexTCJHQk0COScghQJZLJcdmgnYHn9TdK0Fbc/lrimeI36
	 vvT2/Mjki5v7F4AFD2GXtc/DYpb/izFX+c2tMBRS/fsht4r4kaySmiay2I6xB6p+AGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798632467;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Inn7wAI4099S90cJ55UH3DHvC1EHVfctpsg42FnQOl4=;
	b=sO+D9KB5Trmgjqqref6vvD6j9pW1BBRSsY0/w4v+sBOZ53nfx92wI37rXytQ1cElXvkY
	 lUg4rIoFm1cb0BtO+ybAKvuY1ixLNL2dD/AZ2anp+YKoN1CNXRQ7IDY7MruFYsZsW32pD
	 86m1iQKJMEhWOZQYAJGRHBfL1IaKP816jaktMoWqIHH5VyFLh4xobfA2xW1kmHBG2e+T2
	 ckOFwyo+wU3MrthJbQX8C3tl7+9ROMuiaxmfi4pqpVnM4fmw+H+YvAdNUyVDWVFDZikAo
	 s5iZ4xGOtsimRK8fGVGLMlM0wYr6tN3XY7XcSe6n2SkwNkBUykDEGPJdYkBGVOspkpw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0QkL2wn5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2E39606A682
	for <linux-pci@vger.kernel.org>; Wed, 30 Dec 2026 12:07:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2E39606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0QkL2wn5
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3c9992c6956so25654281fa.0
        for <linux-pci@vger.kernel.org>; Wed, 30 Dec 2026 04:07:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798632465; cv=none;
        d=google.com; s=arc-20260327;
        b=Hz9WPHxMRCPN9bTUKksUxADaxCN/82/xxqb8rj7bv3kh09ViTLfWnWqUiwaHHwZiYT
         l8Q1jDkOpa9xteqD1GTY5umUO+GVrDvDxrLywPJtDD3cVU3I6OzzDgH79s4QARS99HI5
         8Awwm5/QGv1cZXLJAZNUGHT98eahyipGxOAiDtzel4Tita98rgPUeB29OvRvJ3xNbEmT
         JgRcZJ5BAPEYl+rkF+0zgBw0/lapRf6+48tesCnO25Wrv7AoKDUIs/94bD7F8EYMylgt
         /Cw/4NDKRVJ1lAJxw3Dl4b/GgLx2YxaFkxuUIYLCSiuUy58MHrMl29MQXaH91zusop6d
         YTPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Inn7wAI4099S90cJ55UH3DHvC1EHVfctpsg42FnQOl4=;
        fh=PX89UuHozKLd1+Wu+cpxq64GyO7yhvV0mpJm3KsByPU=;
        b=c6c1/CaeAaWk9P4Ky9WoHzquJw/2YDxb4oJdhXeygdScGnKSB9QgkxtZ6kWIHCUk3W
         boVRFZGPG6jxERw3oaLOE3i8gm709FO965wPgk7O489u1K8iCQfVdzn+s7xlRXbkWpzR
         yawJVxsrFiFNceY3dM3LVkWzyfSnZ9pwfNy2HG16ALkzrzJ7GHf9NV5T72X4TB+03FzA
         EA7tXnmkQ/dahFhYQuSe8BSmP2upu0sy6uW97vdEfTeTMdrPDaMl8FnBsR971prBOsVn
         5BvvZFSCt7DHvXyk2bflr8DF5TLkQBqiGDWEowEJHVzjQ4YrHnt3DaI7mbbOvmW7box4
         aipA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798632465; x=1799237265; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Inn7wAI4099S90cJ55UH3DHvC1EHVfctpsg42FnQOl4=;
        b=0QkL2wn5KQm+bF4o+0M35hFOjbbO8eh7LBcInNwPPgc7C/1NrS6nkpkIs+tfI33sBo
         JClmi2FsdqO/sXp/zLeejmU1vTuAv7Myc6+Bu58HZCWuhqcz41fHREHQeLO+OxMe9Z+C
         nO1LZL+VS07j/VdElKyf70AxLS61wffSdtiRS0QNDB5ush2YRDbBxa6JLFNcDk5rJsOk
         BN+TfIU1fGveJlaHjIK2SmKrgOJ1LTfLlVKyQMs1MPVATUIhnuYlOImKQF9kEP8XYsRj
         gh3rywX2uxoAXkI3c9vaFRdCVO/VVstP34gGCC3LE9xAp5HzPGFdUeS8iXhfEzSMfmMi
         CUwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798632465; x=1799237265;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Inn7wAI4099S90cJ55UH3DHvC1EHVfctpsg42FnQOl4=;
        b=cplvbbtc7NwkEou2rHHQTqrIQSfO4YbyOApd8HTY+ojll8Tf8Bk/I5ZFpHZCbASN/n
         7U3+hpLJEBZKV8MAtyYeTinD3T3CtiNZNBSKncK2vRw7UKgZIA+Q1bK9gkhmFoexGbKh
         dte/JGyrnhQnaAW9l7iPzVYFdAsFy3kHJXs9E6qQU0aC9lZ9w1c7GhyVSU7S/rbaOKST
         0UhRGywtXgQv6i1wftRpcVwRCUf+mFvfWbmuiMrNs5eZj8v735SnstcHev8mtaFPfMQv
         etpWtd1z33CMgeNW9vQrIGuO+wd0OoPFC5TyWc75a8MO79eIZ+ASs9GvercLRW0bgvCd
         FiPA==
X-Forwarded-Encrypted: i=1; AL+hErHklorzDEkXlGh5LizohjNnMX7jsJcI0RIcl7IhGbE/3p75DptQRiQxwaNC+e5iLE71r7fGsu2y0Es=@vger.kernel.org
X-Gm-Message-State: AB4q+uEj9KHVgZIatFzbU1nWWPbXhP1aNQn+KrdGxS7jlQ//g+JT5wOE
	e6Okfz9Y59PCVKspl7uEhGN8wzg6TP4tdrDsctx2zIIWgIB6JUKIim+hSPt590FOuvJHC/pmY5p
	fkRsd1g4+KWlW2xD3IIKc+eBgGC6q2bY=
X-Gm-Gg: AZFdTZdjttg81GYvWVD5ALCVH/LLYAaywlCmkroRCg6Nn/0D3gqxcL/RjlS2JqzhzaM
	kQ6N5yueQTrNmZfkCFg2pyXtUkCyds/heVABNPhezJR0ZDeoc0KAa6dfpnDVe/RzJEiKf2FLGMq
	3Wh/Tg7RnJ/H1LzejRj1/i5Y0E4XQeN5dUKnxMRnZM1lVRyT8fHJO057BV/YQSmCO6fF/gSRmCs
	jpHO7vkQIiKO7nG+i8dtIUxJbaVPiND/I2dq/q80g+88NtHxXuvpE9PqcrQfQdzF8B6XXoC62zq
	+xQcoCg0tkSLDZ6pVBJCVrFxKqVgWJy3vNqihaewuyDKumZrWdjNQE+6+ee10aF8F/zXdnae0/+
	7ug2Rd4h60L7gWs8G3NUR+pl4uoUzB7o8UtoWCL/oLtRo3BtIZpU4lq/xiqVW
X-Received: by 2002:a05:651c:2106:b0:3bc:cff7:2e8f with SMTP id
 38308e7fff4ca-3c25367e384mr60088921fa.9.1798632464772; Wed, 30 Dec 2026
 04:07:44 -0800 (PST)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261230100616.927035-1-diangangli@gmail.com> <sashiko-outbox-292683@kernel.org>
In-Reply-To: <sashiko-outbox-292683@kernel.org>
From: Li Diangang <diangangli@gmail.com>
Date: Wed, 30 Dec 2026 20:07:32 +0800
X-Gm-Features: Aa3M54pYf4WfqyEengnsipdP34O9W39-LSq2HuRA31FLT83IR3-z0qGMdv3Vjvg
Message-ID: <CADPgJOtr0EHfFwF1wJ=EW+s5LLmBVK5-nuLL=JvZyHq2zY2jpw@mail.gmail.com>
Subject: Re: [PATCH] nvme-pci: tear down controller on pci_channel_io_perm_failure
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org, linux-pci@vger.kernel.org, 
	Diangang Li <lidiangang@bytedance.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, 30 Dec 2026 at 18:19, <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] nvme-pci: permanent failure teardown leaves multipath
>   requeue_list bios hung
> - [Medium] nvme-pci: pci_channel_offline() check skips teardown in
>   nvme_error_detected()
> --
>
> commit c46bae0e32883c810f811357222e64ccc725e583
> Author: Diangang Li <lidiangang@bytedance.com>
>
> nvme-pci: tear down controller on pci_channel_io_perm_failure
>
> This commit updates nvme_error_detected() to transition the controller
> through NVME_CTRL_DELETING to NVME_CTRL_DEAD and queue ctrl.reset_work
> on pci_channel_io_perm_failure when the PCI channel is offline.  It also
> updates nvme_reset_work() to jump directly to teardown without reset
> failure warnings when the controller is already NVME_CTRL_DEAD.
>
> > diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
> > index d594160b14e51..9599f0c6384ca 100644
> > --- a/drivers/nvme/host/pci.c
> > +++ b/drivers/nvme/host/pci.c
>
> [ ... ]
>
> > @@ -3753,6 +3756,7 @@ static void nvme_reset_work(struct work_struct *w=
ork)
> >       dev_warn(dev->ctrl.device, "Disabling device after reset failure:=
 %d\n",
> >                result);
> >       nvme_change_ctrl_state(&dev->ctrl, NVME_CTRL_DELETING);
> > + out_dead:
> >       nvme_dev_disable(dev, true);
> >       nvme_sync_queues(&dev->ctrl);
> >       nvme_mark_namespaces_dead(&dev->ctrl);
>
> [Severity: High]
> Does this teardown path leave multipath bios stranded on
> head->requeue_list?
>
> When pci_channel_io_frozen moves the controller to NVME_CTRL_RESETTING,
> nvme_available_path() still returns true for NVME_CTRL_RESETTING, so
> failed-over and newly submitted bios with no other live path are queued
> onto head->requeue_list in nvme_ns_head_submit_bio().
>
> On pci_channel_io_perm_failure, nvme_change_ctrl_state() only calls
> nvme_kick_requeue_lists() on transitions to NVME_CTRL_LIVE, and
> nvme_mark_namespaces_dead() only marks per-path ns->disk instances dead.
>
> Because nvme_remove() does not run here, bios on head->requeue_list hang
> indefinitely.  Clearing controller paths or synchronizing head->srcu and
> kicking head->requeue_work after marking the controller dead would drain
> and fail them.
>

The existing nvme_reset_work() failure path has the same behavior since
commit c7c16c5b1967 ("nvme-pci: don't unbind the driver on reset
failure").  nvme_mpath_clear_ctrl_paths() and nvme_kick_requeue_lists()
are internal to nvme-core, so draining head->requeue_list when a
controller enters NVME_CTRL_DEAD is better handled in a separate
nvme-core patch.

> [ ... ]
>
> > @@ -4350,8 +4354,13 @@ static pci_ers_result_t nvme_error_detected(stru=
ct pci_dev *pdev,
> >               nvme_dev_disable(dev, false);
> >               return PCI_ERS_RESULT_NEED_RESET;
> >       case pci_channel_io_perm_failure:
> > +             if (!pci_channel_offline(pdev))
> > +                     return PCI_ERS_RESULT_DISCONNECT;
> >               dev_warn(dev->ctrl.device,
> >                       "failure state error detected, request disconnect=
\n");
> > +             nvme_change_ctrl_state(&dev->ctrl, NVME_CTRL_DELETING);
> > +             if (nvme_change_ctrl_state(&dev->ctrl, NVME_CTRL_DEAD))
> > +                     queue_work(nvme_reset_wq, &dev->ctrl.reset_work);
> >               return PCI_ERS_RESULT_DISCONNECT;
> >       }
> >       return PCI_ERS_RESULT_NEED_RESET;
>
> [Severity: Medium]
> Can pci_channel_offline(pdev) be false here even after a prior
> pci_channel_io_frozen?
>
> In Xen PCI passthrough, pcifront_common_process() in
> drivers/pci/xen-pcifront.c forwards both pci_channel_io_frozen and
> pci_channel_io_perm_failure to ->error_detected() without updating
> pcidev->error_state.
>
> When Dom0 recovery fails, this early return skips the disconnect warning
> and teardown, leaving the guest controller hung in NVME_CTRL_RESETTING
> with frozen queues.
>

Before this patch, nvme_error_detected() did not tear down the
controller on pci_channel_io_perm_failure either, and
xen_pcibk_error_detected() calls kill_domain_by_device() on
PCI_ERS_RESULT_DISCONNECT anyway.  pcifront_common_process() never
updates pcidev->error_state, which already affects nvme_timeout() and
nvme_pci_ctrl_is_dead(), so any fix for DomU belongs in xen-pcifront
rather than dropping the pci_channel_offline() check here.

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230100616.92=
7035-1-diangangli@gmail.com?part=3D1
