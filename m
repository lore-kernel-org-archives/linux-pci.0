Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797979181;
	b=FBUarKxpaP6s/eQO+KR5Mj7irR2FIgFZ6H+wGNgKYsMl5bv1YswNB6INqpKRcdsaEjPr
	 Mz5lMzTHIxo7x5BorgI1c8lW5wpTQ0IShD/lc9U8EjfGNrUWnU74KTf1TU8AmgJdGUeAc
	 bpkeAve5NKDr4wrwO9lIk2CBiTOsLnmV9KoX1P6MRVOx4X10GyivUng1eMEeWCZMUD6Ok
	 Rhvfs9wdeZJ+8MGP8rCU6TM2Rvg+mhN9tzeEAUFW6Quh5e9Qu1vrbzl3oOiamysKZeV9C
	 R5ooOqeIUa6ATykwRe2YFHwQvFrZ9Ld029MKQ/79oSgnTl3Wa7KbblJ/Phm/bvBaWUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797979181;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=N0tmn3iAYg5SbJOcYp4h51R3UfRZEoxMCRaqCjRaBEs=;
	b=Lo0YFO+QXk1ITOZzCUSY16YxrNpRu66oyLQN2F9IVHFaO64p90pbAc0rw6rAgbs+tC7d
	 E/HoGZ0Tifs5DZ12TpJf+ml5asFjvdtn/PfXnhtpYnAr7TB6fDYdS+VKkGrY7O3Zx9u5k
	 hTeFPT+g+HSS8C6gyMFJuOwKcZNdKd7M9ibc7l6X2r66hk3HN5U2vLVkQJQHDVXtPyqZm
	 BqgTkalA4bIGJCa9dVXutqtp/qi/7kGXTTOoss2W6FcHfFBn2pWQWoGyxW+bPloguQ03G
	 QCJEKa1Hkj/htv6A9uKJF7Y2nQC390whVTLOb7FrMXHr3MxiGbnKCnFAfOCwmDBModQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xvFtBdip;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 656E8606A31A
	for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 22:39:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 656E8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xvFtBdip
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-5603d476bc8so13358501cf.1
        for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 14:39:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797979180; x=1798583980; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=N0tmn3iAYg5SbJOcYp4h51R3UfRZEoxMCRaqCjRaBEs=;
        b=xvFtBdip5fnau2bvZ+usV6T+236Cg3c+4GkqTofs0RnJ5AqZHFyh8I1mB1TVDJu/6u
         8lVONQonpDaxMWFGo3ykUhRfLHxpD3j3oq+JvZc9eIy+NrtlZrL4XXBlS4Vd69vmdFm9
         /fSlHU+gpKn+nJ7bZr47tqwSLqScH6JvBmehBtvpofy1cL98tg6vtC1tZ/bckc5tO5WZ
         mbEUOToKYmcjJctZtFt0qVkcmNzoyF01UMOaRz18ky6684F+7A37ertAG81C4NQKV1TD
         oCevSQOF4cQgDzq9tzpjLnJ5Z+qk4nut8VXeTzV6r/5abikuHi//gzgbb86koxyWbaFT
         7qZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797979180; x=1798583980;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N0tmn3iAYg5SbJOcYp4h51R3UfRZEoxMCRaqCjRaBEs=;
        b=0hyXD4YRfFHxkRZkHkTpYijs8q6hsa/212erWQftpz3pt0DXuORAL207XOZuxCw5CI
         Zdkvdmabs57rChiDZ+lcMhtnvtLLcgcFXUfehjxA7tcpU/0MgMW7lceeaFIRNx8r++78
         EcX8Aoobe5wf3l8VT0tqhw4/ex2wuA81hpcJ5rFu8o9dmvfl82v6d/J5D3nlqkSr2JD1
         nCBwa8mGM5XxdKOTeL/gdhE46LCQsVsQ3q6sStsVvWySK2tIJ9Nq7LfKRdvyC7sH0L1i
         yXVgjihlKhvzd0ZYvQLccvAYJbMKrRRO46PpsXB2Fk+f1azPYxxkgbPfqUugrSOzISHQ
         /ftQ==
X-Forwarded-Encrypted: i=1; AL+hErE81d+ddvX0dLO1mJ+/LWEnQP6LRFDbf5apUQ+BPrW7FBzuI+9C/P9RngwcWUEaa16I8KzihyeVdl4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvUq0FcQkVZ11TUYs69IOTZf0/SEIKsGT9gqS8MdaemUnqxZ+w
	IjU5s+l9xTElHZmfhPWzaQpGNVpQodK5cke0wHDA98gcdhz9cRIqtlIh
X-Gm-Gg: AZFdTZe3MAxPBH639NeOO65Qi3uuBELAkpP/Ba3OG8g3OC3n6rhixtPMe2iNBj5/4sK
	LkK8VDS2FIn5t4VNeRyDBxtA3qFQxKzUF89vXUYj3wg59ywCdrCJvN27WmB5QMvWwxFtIVsilrT
	QToDwp/bLso9z0gKthweiTP0km4WTMFPPXZ66tJWzBgGCk6oM7HQ2yPAGovd1BgrYKZhSfm1uz/
	pCXXmA+gM1YiIjmiOWcCkOLeUp3OhXgf7O1J7jpFiLJEzYIPp1v+qnaoz9MzWDTqNYyp7OVUIOX
	7CTmwIQlRTDNYRyrTHBAyJK7EBhdNT89AdcWVOP/fUd1RiAmBGcnpt9KtwuRFOYNmoMNNf4tOt1
	TiQ3HyaMnfaoO8maxqYJE5v3bGq1IE9ZSsX3jDchfWBbQW2qexjY9cyn1HnJQoaLpthVS/pz/DC
	zDCftFxMqronEI1nn9rTbdKiQI4M75UjcZ4w4jBkcyelqNBuzNx+InMwmBGfpiLMN4N4f9HRlkT
	464uRpLrh8TBz5tXrI/L7vtI2qVcvwKxXJZ/6oBV4USGCm+Pes4BdEDZ6ZpDrAWTtCQPBIxSEz/
	HsuuW4ukp8y6E5Pjch2kdelXr+Gy/1PAVqrc2dBDikz7dKfePBOf85aDwoFngQqgbWKFmdGXuBy
	EBXIdsLn5GBoCap8XCzW3SfryYUhUdoC5iZN69GTzcMCf8CeE59gt3vY+01IQv+D6FduCBc7qFb
	Mu
X-Received: by 2002:a05:622a:54a:b0:560:2779:5487 with SMTP id d75a77b69052e-5608f491608mr63466461cf.58.1797979180278;
        Tue, 22 Dec 2026 14:39:40 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([71.18.96.12])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607e13a235sm67998351cf.17.2026.12.22.14.39.38
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 14:39:39 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] PCI: Keep the size found in a bridge memory window as optional size
Date: Tue, 22 Dec 2026 14:39:34 -0800
Message-Id: <20261222223934.65512-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <fda03a07-762a-aa5d-b9cb-de84eb9f67bc@linux.intel.com>
References: <20261221221534.54405-1-evanfengff@gmail.com> <fda03a07-762a-aa5d-b9cb-de84eb9f67bc@linux.intel.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue, 22 Dec 2026, Ilpo Järvinen wrote:

> Kernel saw very much correctly that the window is unused. For future
> hoptplug reserve, we've hpmemsize parameter. If that parameter doesn't
> work in your case, then it should be fixed.

Thanks for the review. You are right, and the parameter does not work
here. __pci_bus_size_bridges() adds the reserve only when
is_hotplug_bridge is set, and nothing sets it for this bridge: it is a
conventional PCI bridge whose slots are handled by acpiphp, and acpiphp
sets the flag only in enable_slot(), for a bridge it finds in a slot.
With pci=hpmmiosize=64M,hpmmioprefsize=256M,hpiosize=8K,hpbussize=8 the
card fails in the same way.

> This proposed change means a window can never shrink, doesn't it? Which in
> turn means some other cases will break.

It does. In my own test a 512 MiB BAR below a rescanned bridge is
assigned without the patch and fails with it. Please drop this patch.

> Too little information to actually see the root cause. This is just
> secondary effects and the root cause occurs earlier.

The setup is QEMU -M pc with an empty "-device pci-bridge" (00:03.0,
bus 04). I remove the bridge through sysfs and rescan. The kernel then
prints

  pci 0000:00:03.0: disabling bridge window [mem 0xfe200000-0xfe3fffff] to [bus 04] (unused)

and an e1000 added to that bus later gets no memory for its BAR 0.

> Don't you specifically ask for this problem to happen with hpmemsize=0
> param (that no reserve is left by the kernel)?

No, it happens without any pci= option. hpmemsize=0 was only needed for
a second setup with PCIe root ports.

> In addition, I actually would want to do realloc=off such that nothing is
> released or downsized, it would just keeps the sizes as they are

Would it be acceptable to set is_hotplug_bridge when acpiphp registers
slots below a bridge, as quirk_hotplug_bridge() does for one bridge
model, so that hpmemsize works there? Or is it better to wait for your
pending changes? I can test them with this setup.

Thanks,
Yifan
