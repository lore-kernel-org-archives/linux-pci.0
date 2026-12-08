Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796708265;
	b=CykQksz/EQkufnStyGvoEcOQX5ODUcafVAOTFp/5fDjXsgKW7DHhQ0vvLtCnswDPJaJO
	 zSOM+t3hFw1B7Z1c9z4AoEiwuJHygBTG0tT9LQd9xp1EgBVfC5GcGzEGI5yuxDQvDk+ME
	 8qI5t7dQIhTsu7U5HvExWGp/0DeZwR2ebazWcw2HwxgC50axwP2xpf+c8124DHpeCst3v
	 gtjve6Irfy187xAa3FGCAmsqy7fRhUAjrTZV7ORiiecVJZH8zILpqR2fRU6xwEulvFWxB
	 CHrbMKom3KF3PKHuXh4WCHI3nfjh7T44MWw1KYJegsuD9QaTebbua9Ck/VhlUIkQrQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796708265;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ecXlNxm+hllEiYnZNakTqwgNnruoXNKaXQmsjM/lXzs=;
	b=q1DxTCuljSOtAuP6oE5rwTUHqcKoDdWS19Pmpfi0jUhLrcFqCm/UHZWg4MvytP0JGbss
	 37KnjYvWyg6T8yvUckILB+pTPq/zXWEqCUQPRErZHaisJ9gh4TXv1hKzRssrqz0ftbEd7
	 1rtpHSq0V93z6yq32Moal05g/e6c04cBwfM1FpgL7eVEraYRXMBaQs01md0N0piD80ezT
	 oS3o/bU8A5NR2Tr8Tqp4Q6czA7UjXeE10ktPddYky5U6RlzmAVuvJybt3R9D482ERyvmw
	 AUxnwejX+4/9s2sv4CHJkxirlImCaZnRbP0Z99dMI6ZQprNzeVp3LSFuhzQN2pM9tqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kg0duDC9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99FA6606A31D;
	Tue,  8 Dec 2026 05:37:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kg0duDC9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D81001F0092B;
	Tue,  8 Dec 2026 05:37:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796708265;
	bh=ecXlNxm+hllEiYnZNakTqwgNnruoXNKaXQmsjM/lXzs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kg0duDC9C+y86H32t0hYxhTAc2WBXueOX7RM3xYE4QIKE+BWkyvzGL67aLd+IS3hB
	 Dkkb62h04bgm3KsgO5OCjmByaYo9yrx33ZjxQ8k2QC62f+1w/nib3I/AfNZ8jZRgCa
	 nvnT3w4EW+u+dNNpn9S7Wt/yD5gi4mqbw/NStorhqoJLlicizkHss1yqkstlNoAcgY
	 /ddeFj/5JWRtH2BzhwlYfAtkCHhhxQAmGnzYw/SJ2K+V/OxFXR99aXbbrtc7kfxLHm
	 C3/ib2970Bz9DlD0ZYMekz+Cb1bXsBvux2m9ODx+DfqmRv6f5CAJ9cNJQlcly5cE5X
	 U2zf/nW9tYPQQ==
Message-ID: <sashiko-outbox-255811@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 6/9] usb: dwc3: qcom: Add support to keep GDSC On
 during host mode bus suspend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jagadeesh Kona" <jagadeesh.kona@oss.qualcomm.com>
Cc: linux-clk@vger.kernel.org, linux-usb@vger.kernel.org, linux-phy@lists.infradead.org, linux-pci@vger.kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-6-9d9ef2e48434@oss.qualcomm.com>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-6-9d9ef2e48434@oss.qualcomm.com>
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
Date: Tue, 08 Dec 2026 05:37:44 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] usb: dwc3: qcom: GDSC stays on in non-wakeup suspend after
  runtime suspend
- [Medium] usb: dwc3: qcom: dwc3_qcom_resume() clears GDSC hwmode before
  clk enable
--

commit d03fcb357c48aa85cbf83b65a556ecefe1edee61
Author: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>

usb: dwc3: qcom: Add support to keep GDSC On during host mode bus suspend

This commit enables genpd hardware mode in dwc3_qcom_suspend() when
suspending in host mode with wakeup enabled, and clears it in
dwc3_qcom_resume().

> diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
> index 850e377aaab6b..0b514a6b28691 100644
> --- a/drivers/usb/dwc3/dwc3-qcom.c
> +++ b/drivers/usb/dwc3/dwc3-qcom.c

[ ... ]

> @@ -410,6 +411,7 @@ static int dwc3_qcom_suspend(struct dwc3_qcom *qcom, =
pm_message_t msg)
>  		for (i =3D 0; i < qcom->num_ports; i++)
>  			qcom->ports[i].usb2_speed =3D dwc3_qcom_read_usb2_speed(qcom, i);
>  		dwc3_qcom_enable_interrupts(qcom);
> +		dev_pm_genpd_set_hwmode(qcom->dev, true);
>  	}
> =20
>  	qcom->is_suspended =3D true;

[Severity: Medium]
Can this leave the GDSC powered on during a non-wakeup system suspend
after runtime suspend?

Host-mode runtime suspend calls dwc3_qcom_suspend() with
PMSG_AUTO_SUSPEND, so dwc3_qcom_wakeup_enabled() returns true even when
device_may_wakeup(qcom->dev) is false.  That sets hwmode to true, and
genpd_runtime_suspend() -> gdsc_disable() then skips collapsing the GDSC
while still marking genpd->status as GENPD_STATE_OFF.

If system suspend later runs with wakeup disabled while
qcom->is_suspended is still true, the early return in dwc3_qcom_suspend()
disarms wakeup interrupts but leaves hwmode enabled, keeping the GDSC
powered on across system sleep.

Simply clearing hwmode on that early return would not collapse the GDSC
either, because gdsc_set_hw_stay_on() only clears sc->hw_stay_on and
genpd_sync_power_off() returns early when genpd->status is already
GENPD_STATE_OFF.

> @@ -426,6 +428,8 @@ static int dwc3_qcom_resume(struct dwc3_qcom *qcom, p=
m_message_t msg)
>  	if (!qcom->is_suspended)
>  		return 0;
> =20
> +	dev_pm_genpd_set_hwmode(qcom->dev, false);
> +
>  	if (dwc3_qcom_is_host(qcom) && wakeup)
>  		dwc3_qcom_disable_interrupts(qcom);

[Severity: Medium]
Should dev_pm_genpd_set_hwmode(qcom->dev, false) wait until after
clk_bulk_prepare_enable() succeeds?

If clk_bulk_prepare_enable() fails during host-mode runtime resume,
genpd_runtime_resume() rolls back via genpd_power_off() -> gdsc_disable().
Because sc->hw_stay_on was already cleared, gdsc_disable() collapses the
GDSC and wipes DWC3 and xHCI state.

Since rpm_resume() reverts the device to RPM_SUSPENDED without setting
runtime_error, a later runtime resume skips dwc3_core_init_for_resume()
and resumes xHCI with dwc->xhci_power_lost still 0 against wiped state,
causing an xHCI crash or SMMU fault.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-usb-pcie-g=
dsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com?part=3D6
