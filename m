Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207596;
	b=rQ/UekrEJLkjVZ27o5RNCqoQ0DapZ16snB1PbqcYG0Z1Mqtrj18tJgdGPrER6TpdBFOn
	 R8E+JQa0T31AscHMPbfRQEjYYXwF1IHznC1sQfKA6RSr5aq9DGYteFJ/12iJO5zPc4sVY
	 SUX0bdTnUPU1bkNWZhNv1Vy57dTJrrERxVDU0hLMi9ts+gJOqe+ICIHp4ndc1xDLS3uuh
	 4ZewfXktB+BybXIdHGYUGnCNm5kK/wFGLJPwf88wgCnNpym7P5nRAzqMXAh1MdCuzcmjN
	 My0WvBqiFtxUbiqc+qYfct5zH9hcot/EStVjzblJc5528bAiJ9rd8RsBvhTXg5C3PNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=8nZ3GWiviff2M2vy02kscZl7JkkLG76BOUaAI558B9U=;
	b=G0p3E8xBEMSLnyqSRpXcOO+p1htwvel/uUjZCQwEsfFWLKT7IOgE8fcBLV8OaLi0DSFZ
	 n7wjYSak/mZw2/wqBBFOzmZcg7DxkCnGtUd11fhKAMyIijLQrZXKNNVLvqmUVMjhF4zfD
	 ezLWLMHsWtH8wFtW/w6OcImK6HxztRLeuyrB6Ss5lv3yNKk2ck8fdccuAtzSC7AfULIfh
	 Rk8ukLSZwAmLPNoarkRJDbPwAbhPxcIRHyV9NzA0gFumKAK9GkEOQnqWvHD1TzqNV509I
	 ND0+Fl3w/8GkPgcTlZ+TSQWMXnRBvWms9Il1Vvxq7jFzUAgs2RC6wspbaHu/IlDHrlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WF4mtdWA;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 471CE606A31A
	for <linux-pci@vger.kernel.org>; Wed,  2 Dec 2026 10:33:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 471CE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WF4mtdWA
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c51373ae637so1040951066b.3
        for <linux-pci@vger.kernel.org>; Wed, 02 Dec 2026 02:33:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796207595; x=1796812395; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8nZ3GWiviff2M2vy02kscZl7JkkLG76BOUaAI558B9U=;
        b=WF4mtdWAc++ZHPavtQrmBf+y3NKkXcLVeOdFeL/pBDB+L45NyX2Qi/G0x9+6zMRaUq
         M1zvE7LDPjB6VRbLduuo81/Uv6sL/xRuXWyS8C+prCGsaAalj4othqbet+z8qfMmT/9q
         B0R0WJsnkTTW/sNHF/BjO7Y15QwJOEl/eNKMDWM6R8Kr6N+kdAxKJResSelCaeKAnezA
         AQo9q3UUxQ6FVgGqORnJcKxvvDOjkDrwNchvZi1G2EeTh5Ewx0stzREcxveWu9q9DaTn
         FhX848oawnhobSzRaAaXRpRqAj5O91CZk8qXk/R8Q9oS/liM5sm+UwHBOT7i4Mpjus9P
         9ZYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207595; x=1796812395;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8nZ3GWiviff2M2vy02kscZl7JkkLG76BOUaAI558B9U=;
        b=ijQUJdokml4hTEoBGaH738E2qQETNnePsq48EutX5Zq7lghcLX7YYqGA1csyUEr+wt
         l8uAP5GHR+iJ5pHginItw7pLoVzg/NXHec/N3tTvoV00lvG7U7gqnT6dBZWsaqovbCJU
         X2SFXEdIE6oYj+RLt9Fr66NUtLKxijPXGVuoZkuRYuLWqsPIKxSyvHMnrjWIh4T275VP
         4RIfi6wsQbaTQvapfWf9DX/LTxtTZqao4RcpFW1E1L94GpCAFrhphXWoSqMEWQTnMRbX
         t+thRxh355IrdoeDTkl+Vf93hBr8+Rb+DSxwrnZrb/vi+LWHxVoULgUq2d+U1BbzuG4U
         SrVw==
X-Forwarded-Encrypted: i=1; AL+hErE3zktzDEM67QZ/MK/Zx19+zA8237WSS3ciuiIWIAdU/dxAoyYu6s6Fi/EJWB4cyTlJR6i2+aGVDv4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/MAC9t9Y8i3oFfZqdXQAU0bM5PEITqXpILKKupHjJrIm/ssX89
	5O+FWlvB+UcfHMDREDcpin1QmTC98csAcj/LbOL5iwxbfCAd4GMxqy5F
X-Gm-Gg: AZFdTZffj6pRokAQ/uJDN+A83TZePr0FUd1gF4IBso7LX6SliIMRQ2VlWDWJSbvh5Lp
	p62b9nzcSGk2+23H6iAogwMQrncYM3Jn2d4R1OoqAB91vdw6xpk7kL2omB0YGPp17R/DRRID78g
	Kkw3CJUVb5s0UP8IOd2ijHXYa2svStLj30scY1E1VN/U6NQ6ZQg8aEfWRmc893fiaBIRhsiAKrT
	X+vf8ejIfFRRgBY2FvsrocqlF3cuQFPEnkcuwkEYLU479/SsybYnYoulSdaxNuZbztHNgHo6u57
	2mkD850CWUrP/M9qD3f3yC0p0A6BvkscLqtrexZtdlxZufQ4EI3JRzX1k84yheYo22s+boKroNH
	qE7Nx6LpUeZFZJGMW81qOOmtt4ygUw9YmhZCRYw0mdoKtl4fJgndKwKOmXsIUb/wgLjvc6Jv/4N
	dkCuvIxMywRPkVD+HH53DTo6JtFgCtbotlf9O9vqUEy7il8HwfLE+J0gtX6nQdU2zEsLq8G/R41
	y6wpPHNgrQp4Ym/JCU49NgqkUwYY2+SASjb8Amf1NJgWXUGU2Q2sJFXVVyz5XkEDe1GyhHuH7/b
	X/H6Ii+nirJt4gQ9YwwvelbjR6nJv936M02uvmte72dTM/NA
X-Received: by 2002:a17:906:7944:b0:c41:8e21:4d58 with SMTP id a640c23a62f3a-c513a41edc0mr3173017166b.5.1796207594497;
        Wed, 02 Dec 2026 02:33:14 -0800 (PST)
Received: from hekasnap.home.hekalab.eu ([2a00:fd01:82a4:d100:34c4:da37:4e1c:e424])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8d0dbsm1341867366b.31.2026.12.02.02.33.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:33:13 -0800 (PST)
Date: Wed, 2 Dec 2026 11:33:12 +0100
From: Troels Vognbjerg <hekatombe@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>, 
	linux-pci@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH 3/4] PCI: qcom: Recalibrate the PHY on temperature drift
Message-ID: <aw_wt6OJdKN1Q5P_@hekasnap.home.hekalab.eu>
References: <20261125-glymur-thermal-fix-v1-0-b93a9feae156@oss.qualcomm.com>
 <20261125-glymur-thermal-fix-v1-3-b93a9feae156@oss.qualcomm.com>
 <sashiko-outbox-233155@kernel.org>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-233155@kernel.org>

On Wed, Nov 25, 2026 at 10:45:08 +0000, sashiko-bot@kernel.org wrote:
...
> > +			ret = pcie_set_target_speed(port, PCIE_SPEED_2_5GT, true);
> > +			if (ret)
> > +				dev_err(dev, "Failed to step down the link speed: %d\n", ret);
> > +
> > +			/*
> > +			 * The device below may not be able to train to the
> > +			 * original Target Link Speed, which is reported as
> > +			 * -EAGAIN even though the speed was restored.
> > +			 */
> > +			ret = pcie_set_target_speed(port, speed, true);
> > +			if (ret && ret != -EAGAIN)
> > +				dev_err(dev, "Failed to restore the link speed: %d\n", ret);
> > +		}
> > +
> > +		/*
> > +		 * Update the reference temperature of every zone and not just
> > +		 * of the one that drifted, so all of them measure their next
> > +		 * drift from the same point in time.
> > +		 */
> > +		ret = qcom_pcie_recalib_update_ref_temp(pcie);
> > +		if (ret)
> > +			dev_err(dev, "Failed to update the reference temperature: %d\n", ret);
> > +	}
>
> [Severity: Medium]
> If stepping down to 2.5 GT/s fails in pcie_retrain_link() after
> pcie_bwctrl_change_speed() has written 2.5 GT/s to PCI_EXP_LNKCTL2_TLS, can
> PCI_EXP_LNKCTL2_TLS be left stuck at 2.5 GT/s?
>
> When the step-down retrain fails, port->subordinate->cur_bus_speed remains at
> the original speed, so the subsequent restore call hits the early return in
> pcie_set_target_speed():
>
> drivers/pci/pcie/bwctrl.c:pcie_set_target_speed() {
>     ...
> 	if (bus && bus->cur_bus_speed == speed_req)
> 		return 0;
>     ...
> }
>
> That skips writing the original target speed back to PCI_EXP_LNKCTL2, leaving
> TLS at 2.5 GT/s so future recalibrations are skipped and any later retrain
> drops the link to 2.5 GT/s.  Also, qcom_pcie_recalib_update_ref_temp() runs
> even when pcie_set_target_speed() fails, advancing zone->ref as if
> recalibration succeeded.
>

That is what I see on the ASUS Zenbook A16 (Glymur).
A temperature-triggered recalibration leaves the NVMe at Gen1.

As far as I can tell, this is caused by pcie_retrain_link() returning
before the hardware asserts the LT bit.

Instrumenting pcie_set_target_speed() to log requested speed, bus->cur_bus_speed,
LNKSTA and LNKCTL2 at the start of the function and before returning shows:
        setspeed: req=0x14 bus->cur_bus_speed=0x18 LNKSTA=0x3045 LNKCTL2=0x0005
        setspeed: ret=-11 bus->cur_bus_speed=0x18 LNKSTA=0x3845 LNKCTL2=0x0001
        Failed to step down the link speed: -11
        setspeed: req=0x18 bus->cur_bus_speed=0x18 LNKSTA=0x3845 LNKCTL2=0x0001
        setspeed: skipping retrain

Gen5 restoration seems to be skipped due to bus->cur_bus_speed still indicating Gen5.

Adding usleep_range(1000, 2000) before the second pcie_wait_for_link_status() call
resolves the issue, although that hardly seems like a robust solution.

Regards,
Troels
