Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533823;
	b=bNkusx660hR0JimOQFMOzGFTOuYifuS5JISc6knu9RndNdRlaK3LhbsWv/nxw7PDLMuE
	 g9Rf+DnjdAm1x0WGx8zXlpNTuOPvTm/BwC+yh/15WqUvsAkNBm2CXlIhN9RRevt9f89Ki
	 gGsbLxv14cROZ5RxjvvBOGDz3oc2TLqJRSCGdiC2cneSFmyFrK2IgMVE0dRYMHSci2M8y
	 ZOH0N6GgJKB6h376gInlUsi1qAB4GXuMufR+YzzM0QKnAMR2odkrqCAZa+TOmyKo6rITr
	 vhVzqBt6MjVKFWG8gYWICgSoASpludzgSGOOjOyDnnBxIz+F6VCIqPLjHwiruEWKZGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533823;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=m5OqRw/AmfAfiIupCFOcZ3u2QaSSBiR8y0wX5Bsf4zs=;
	b=l9ssPPxd17VmChUl8NEZKMVE2H7G8PKWT09xWhpk7Fqe33R7JONh4ex5V3LkYAwLep68
	 4ZvxnssUBAI8qbvwnoBWF8WckZeyOnJ+vfQIHlnJ1wgcjMvcEnXrWcjYy/bM3mqpUtJus
	 SqmuJ8+Gtkp4T9YF0lRnp5HDT7AioEusVktxLuIwihsaEqMW1ibephSBP9oitdkupHxlQ
	 mIKrh9PLYDgX3dZO56rKkKWif3/rd+yGIDlPb77CVxhdGQ0eTJOzDvB57202p1ZjqVFsk
	 IbUdUQNyp1dXyqhhSrFQbAM7OvWswVlz2sOd4qr8apK2KSWakuwHyFYiEYxOJiyY0aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AMVSZcfS;
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4873606A329
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 18:57:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4873606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AMVSZcfS
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso1018044a91.1
        for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 10:57:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797533822; x=1798138622; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m5OqRw/AmfAfiIupCFOcZ3u2QaSSBiR8y0wX5Bsf4zs=;
        b=AMVSZcfSh2XI6+biNxMpsnEHi5NZcXk270/omGljfMeSjmmLGdW8vYjIzUeKuTI52J
         JS2bo3WjyjicvTm72z9PZqCmi5Wz4/+cJcKtvg5dtixTCjLTV5b1CR9meVeuzWyidqTv
         YGenO52KWKJhdUth6ldsGRWflJK8JJjQWNsUEEZhJouIcmOKeZZXKl6IWecSaI0gsKC3
         RUuHZM8aSiw/byKDAO0PswB4riGTfXG4KLqQJkhp/jAJRajLdmvDbctWOVPaJZ/D4vg8
         yVSF7IiB+In1LHIjHT3d+WHzavA4qeCRL9oWGfQRgAsWdC/RqfGrMom63C50C8Gaup/J
         ldYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533822; x=1798138622;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m5OqRw/AmfAfiIupCFOcZ3u2QaSSBiR8y0wX5Bsf4zs=;
        b=d3I5UPcVMcpx/mMdmp/hzmmJKv/ftCwhiOFfFDO/Hlys6Of5T2rc8dNyN6/u69VjK5
         a9YbT0nybXebU9e1oGbhrXTbC3Ia1JTADLGp6kcg5IQqAp8ymjI3su/QPo76Uo3unjeW
         IkhJSitxf3k1KU41a342gUX/6wXwpI0JtMSmmxYTpulsBKiP+SrxIf9qxrJKZzFLB0dS
         W30V0MQ0+3DGd0ln3uw8eFr2eB+gn/W8/LJi5N9s/4S2Sg1hZPx/nSyP9eaP0slMutkw
         N7uZs7qjNBayrVrlbOxBLiLnr0vQ1E78qt/YNNSOX7Ib3/pGpw4InoqOqaO3Q8t7r+H+
         G4Pw==
X-Forwarded-Encrypted: i=1; AL+hErHyLKqKj4Gpz5VP5gDwqjwESXqg9l9MROZJ3mQ8Wali7WLXM0QTECWyFkAe3z+iBUUERCwVk6me400=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7sza3+OCa0GJkNhJ8VvUkW6g5YXH1JF8seyo8OdYOFfIlWe4q
	ctOdtTCnYjO6aeysRcUeVWu+AzgIAgAKptB//PmHt+qGkfn3BiNnsMw5LyhQQOwKJKCyyyK23+T
	iMjJlmuoakbGNbACLp/WrfuqA1pZwTdwQkg==
X-Received: from pjwo18.prod.google.com ([2002:a17:90a:d252:b0:3b5:7aed:d10])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:2709:b0:3a6:f1d2:57f3 with SMTP id 98e67ed59e1d1-3b9702eacefmr1973124a91.58.1797533821919;
 Thu, 17 Dec 2026 10:57:01 -0800 (PST)
Date: Thu, 17 Dec 2026 18:57:01 +0000
In-Reply-To: <20261217131140.84093-1-sieberf@amazon.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217131140.84093-1-sieberf@amazon.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217185701.1397594-1-rathodpriyank@google.com>
Subject: Re: [PATCH] PCI: pciehp: Power on an occupied slot whose power
 control reads off
From: Priyank Rathod <rathodpriyank@google.com>
To: Fernand Sieber <sieberf@amazon.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, Lukas Wunner <lukas@wunner.de>, 
	"=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, Shuai Xue <xueshuai@linux.alibaba.com>, 
	linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org, 
	nh-open-source@amazon.com, Hendrik Borghorst <hborghor@amazon.de>
Content-Type: text/plain; charset="UTF-8"

Hey Fernand,

On Thu, 17 Dec 2026 15:11:40 +0200, Fernand Sieber wrote:
> If the platform hands over such a slot with Power Controller Control
> set to off, nothing ever writes it on.  A later removal request then
> skips device teardown because __pciehp_disable_slot() refuses to proceed
> when the power controller already reads off.

Syncing PCC and PWR_IND_ON for populated slots handed over with power
control off makes sense, especially since PCIe r7.0 7.5.3.10 leaves PCC
without a defined default value after link reset.

As Sashiko noted, though, checking ctrl->state == ON_STATE alone isn't
safe if the card was pulled, the MRL is open, or SLTCTL reads 0xffff
(poweron = 0) at probe, and PCI_EXP_SLTSTA needs clearing after the
POWER_CTRL() writes so latched DLLSC/PDC/CC doesn't hit
pcie_init_notification(). Also worth checking __pciehp_disable_slot(),
which still leaves enumerated devices stranded whenever PCC reads off.

Thanks,
Priyank
