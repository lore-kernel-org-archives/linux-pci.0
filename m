Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437180;
	b=H63oOrMtJ7J+iljmGNDNTCgCPuwOUMTaqIQ9SxIfpCgEAn/N4nhkyfdouDAyF/jJSqgl
	 SsAOVZRZxNRJaO6j9o4YVC/28nXQ4w6OFDQgRuksm66TGBKa0QxTbozkAAppq5mxprYfB
	 9VkttVMC1ci2BpDqpwr7vW6T/XshJ/Jd4Bu2d9iVUnF0AO0AYfym8Ji1Co2M522Mq54ES
	 rfWL3qaApPI7MNQLUBsLF4adYf3ZO1PU/cQUYRpslXa+nT8YMbfhF1juYuvo6YvrjSFLD
	 /ubg5P34Msh4ehBOtdX8xl2ch3w3ABs3IkboSv+R3ckbwKusk6kT2N87pepraXXrdLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437180;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0wwaAKc2EnZe1nr3GOiuDM4Vn/RUegvA/e8xpPj1xxg=;
	b=gRzkqe6p7JM5x85fZTqQhNmqmHihzsbnk643oStvceRQcyV8ZdDfQ6AjMmgGfP5Io2tt
	 fD0sjGLdG3Mj1uu7cHKLXTG7skgzSc9Xo9p2Mta256OCHLcc6Y18qdNnFUQlrIIF2ai4/
	 lKDG/zImJ5pkJOqNwaR0Fi8jAAKu/247UzKrhd1xMW7UB5Bgi7eYNAi+jaaiXoIwiTYdc
	 8NhH53uf/kkXEbRZ9bGyXaYwW8YyUc/XrUO9axQO7Q2cCiy+C0GpBVpqDpX7o6dgY84N0
	 nbgce/q9tVTU3GF3p3jE+A3O05mQZFKUXzQ0zElzrBFL+lPybudeMokR5teP0Hft1gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RqiHCBLm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 505C1606A31D
	for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 16:06:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RqiHCBLm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC60A1F01562;
	Wed, 16 Dec 2026 16:06:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797437180;
	bh=0wwaAKc2EnZe1nr3GOiuDM4Vn/RUegvA/e8xpPj1xxg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RqiHCBLm9oCduI+PAOElLZXVhXBvxJ9Hz7fE3V/CyDa48OVs8OTloXloeiL49TGwl
	 0OjuUyyVnB9P8/U4ddxhUjbc9rvNn5CsrJ7QYy8GCOPKAFc/9EYY47PCbcB2Hw1cu8
	 1sVnNIQp8L1vTwxNbQyDXTWRlGXfuz39MVjf546Z7zxhs29H4PYCO+OQLv1WHirIsV
	 Bn783mbC0h1wGv4TwPctCFuFsS3HvsGiR+FWW0+uEmhOofpccHPokd595KmqcChiNe
	 FBWbWOPENbh+6XP780+kUXeeQ5K6emVIO8U6MSBdXfRLNiAmY+eTquwQBghu+MDN2n
	 SPp6XBTvhpeyw==
Message-ID: <sashiko-outbox-273410@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH] PM: wakeirq: Let genirq restore disabled level wake
 IRQs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mingxuan Guo" <gmx472@qq.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <tencent_F4F49B820672885341ED9AAE8A72FFF57009@qq.com>
References: <tencent_F4F49B820672885341ED9AAE8A72FFF57009@qq.com>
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
Date: Wed, 16 Dec 2026 16:06:19 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] PM: wakeirq: transient level wake IRQ pulses lost before
  suspend_device_irqs()
- [Medium] PM: wakeirq: dropped pm_wakeup_event() accounting for level
  wake IRQs
- [Low] PM: wakeirq: missing Fixes trailer for commit c84345597558
--

commit b0eba6d91c71c26d303ed4b3bc8d9f66538d9520
Author: Mingxuan Guo <gmx472@qq.com>

> PM: wakeirq: Let genirq restore disabled level wake IRQs
>
> On the Xiaomi Pad 6 Pro (SM8475), the PCIe WAKE# handler ran over
> 20,000 times during a single resume. The root port uses a dedicated
> level IRQ. If WAKE# is still asserted when resume_device_irqs()
> re-enables the IRQ, it keeps firing until the PM core disarms it.
>
> dev_pm_arm_wake_irq() enables the normally disabled IRQ before
> suspend_device_irqs() runs. This prevents genirq from recording
> that it needs to disable the IRQ again on resume.
>
> For a dedicated level IRQ that is disabled at suspend, let genirq
> handle the enable and restore the original state if the irqchip
> supports IRQCHIP_ENABLE_WAKEUP_ON_SUSPEND. Record when the PM core
> enables an IRQ so that disarm only undoes that enable. Keep the
> early enable for edge-triggered IRQs.
>
> Signed-off-by: Mingxuan Guo <gmx472@qq.com>

[Severity: Low]
This fixes a resume interrupt storm caused by enabling dedicated wake IRQs
unconditionally in dev_pm_arm_wake_irq().  Should this include:

  Fixes: c84345597558 ("PM / wakeirq: Enable dedicated wakeirq for suspend")

[ ... ]

> diff --git a/drivers/base/power/wakeirq.c b/drivers/base/power/wakeirq.c
> index ad23f0fa5d1a5..958a517646f2a 100644
> --- a/drivers/base/power/wakeirq.c
> +++ b/drivers/base/power/wakeirq.c
> @@ -351,6 +351,25 @@ void dev_pm_enable_wake_irq_complete(struct device *=
dev)
>  	}
>  }
> =20
> +/*
> + * For a dedicated level IRQ held asserted through resume, enabling it
> + * here lets resume_device_irqs() retrigger the handler until disarm.
> + * Let genirq enable it only while armed if the chip supports that.
> + * Keep enabling edge IRQs early so a pulse before suspend isn't lost.
> + */
> +static bool wake_irq_needs_enable(struct wake_irq *wirq)
> +{
> +	struct irq_data *data;
> +
> +	if (!(wirq->status & WAKE_IRQ_DEDICATED_ALLOCATED) ||
> +	    (wirq->status & WAKE_IRQ_DEDICATED_ENABLED))
> +		return false;
> +
> +	data =3D irq_get_irq_data(wirq->irq);
> +	return !irqd_is_level_type(data) ||
> +	       !(irq_data_get_irq_chip(data)->flags & IRQCHIP_ENABLE_WAKEUP_ON_=
SUSPEND);
> +}

[Severity: Medium]
Does returning false here drop pm_wakeup_event() accounting for dedicated
level wake IRQs?

When genirq handles the enable via IRQD_IRQ_ENABLED_ON_SUSPEND, resume_irq()
leaves the IRQ disabled and handle_threaded_wake_irq() never runs.  That
handler is the only place in wakeirq.c that calls pm_wakeup_event(), while
pm_system_irq_wakeup() does not update event_count or combined_event_count.

For drivers that rely on the wakeirq core rather than calling
pm_wakeup_event() themselves (such as qcom_geni_serial), wakeup_count stops
incrementing and autosleep in try_to_suspend() stalls for HZ / 2 treating
the wakeup as an unknown reason.

> @@ -364,9 +383,10 @@ void dev_pm_arm_wake_irq(struct wake_irq *wirq)
>  		return;
> =20
>  	if (device_may_wakeup(wirq->dev)) {
> -		if (wirq->status & WAKE_IRQ_DEDICATED_ALLOCATED &&
> -		    !(wirq->status & WAKE_IRQ_DEDICATED_ENABLED))
> +		if (wake_irq_needs_enable(wirq)) {
>  			enable_irq(wirq->irq);
> +			wirq->status |=3D WAKE_IRQ_DEDICATED_SYS_ENABLED;
> +		}
> =20
>  		enable_irq_wake(wirq->irq);
>  	}

[Severity: Medium]
Can skipping enable_irq() here drop transient level wakeup pulses during
suspend?

__dev_pm_set_dedicated_wake_irq() sets IRQ_DISABLE_UNLAZY, and
enable_irq_wake() on chips such as pinctrl-msm does not unmask the line.
The wake IRQ stays masked from device_wakeup_arm_wake_irqs() until
suspend_device_irqs() reaches its descriptor.

While suspend_device_irqs() disables earlier descriptors and runs
synchronize_irq() on them, a device whose main IO IRQ has a lower number
than its dedicated wake IRQ has both interrupts masked at once.

Because dev_pm_set_dedicated_wake_irq() does not require level wake signals
to stay latched until serviced, a level pulse that asserts and deasserts in
this window is silently dropped instead of aborting suspend.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_F4F49B82067=
2885341ED9AAE8A72FFF57009@qq.com?part=3D1
