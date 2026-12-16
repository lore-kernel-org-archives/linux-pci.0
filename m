Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444426;
	b=xn68Y7IU8hQ7p8oWrULex8dDQUFKdipYjtPUU8VJdGlAFPYUYVbVgmt8irETDdfM+Yx/
	 5OVAz4WKhHyuFw2IKswHYN8S7H0EUNY1eoyQL8FMhUy5523/fdKiR7qM9XckiBAs3EdUZ
	 Ky0Xmul3aCyOvPg6bs9aaQgaTHQRBuVasipjz3reXTvJ/Rg1npJVkgBaTa3mFfNKqz1vl
	 ta3LONdJMMlXynEgKwBp0vDr3Vq9AmG78zyZpbnF6twHcHtVyPYZVMM1PlU5PBcNXjmNV
	 INZztX0kpOhwNi1oTa/gnVQS2jn4aqAwtYdZOIovoi84uhRmJiG/+pcrw4+fD63kCZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=I0FJh9ZdMnWennxTLOuQ8lrjVyqzbbMP8n6deSWXQpc=;
	b=rThot38SHQt8YuJIjDJjBWP7i+kr7AxN7DB9sfVhnPf+kgiTJLIK1Jz2YxbXCJW2LH7+
	 EeZUoJZl/sQfCTKdb+x0G9LiQK+PtEIfILQWCVIgGwOJHH5LcYwMuZ7tqBiLnQKYdhEk3
	 dmB3hG4HfSmqf2VI9+BO7Z2juCpJCep8fKVm6W2vBwtiFNnp9n5EbOD9t2c8KRf2YQ99E
	 JIM6tAoi8o/8kSI+fLUGsYjzb5wQpmiNLYKDcIxGdjxtHhZtsNWZxX1QZdLtpq8x4faYW
	 y29Edq8iKcJdhHN7+tm00hj87ZFPmp3Jvo7lCjisoZ0kx8geJGKhq5MPs3ARAEXJj/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VH6GcUy5;
	arc=none smtp.remote-ip=209.85.210.72
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C1BB606A69B
	for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 18:07:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C1BB606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VH6GcUy5
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-861598e3f88so2459748a34.3
        for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 10:07:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797444425; x=1798049225; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I0FJh9ZdMnWennxTLOuQ8lrjVyqzbbMP8n6deSWXQpc=;
        b=VH6GcUy5zH03RiovnvdG+EHt5G6xkYZZSTy9S8rJEFiaN8J6CMdCAQNw1KHg4seA0G
         3DG3NUE1tJYJoJ0PBFPkITiYZf0+gTWGQM651KynyDkjmNj2o2c/2q6oZU5r7V+nk8XU
         rmb9OVxpGaNOXxHGhMzlC8VM8NmZ0dOiyeBl3aMOh9JeNhLpm4uGK9xHRerMKVfKrzj9
         Cfw/xMXBcE2lLlX8rtLOztZh05cPzRt9ISsI0DLcsdwcKJjUIVG9n0BQ23lAdsr0H8Vm
         030QNd4XmUP25JHSGW4MQQ8eqbmSpOnqsDwcUO5gPHKiCsBUgnbbb47PdE9Ea8JxiL9U
         E/Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797444425; x=1798049225;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I0FJh9ZdMnWennxTLOuQ8lrjVyqzbbMP8n6deSWXQpc=;
        b=iwsuEOiZIECN31DnA3uAgF2mqhCF9zoo6+u4PO9873CgvqPXsQcwFeF3jrXkasT44O
         HvMsXs0xK23zavwPyLvDpqnSAt6bt6dD24NUpK5rawIdMWlj84fRDAU/bCxkl0WAnWRE
         dfjIcd5ryi+9NZrToFe8lk8aeHD8sBx9XRpAaHmKN9WmHRkTAdqVgdpHV2uXUqtJu2J2
         R7XHA9SBCu84wY8i8kd/8e3WsxyCaoRFbPLnRY0seguQN71JT0OQ0NJr1iXfNN7pwTyQ
         rbN4yZMaLfW5/3dVeaQq/YpXw2AywzYjPl05vt2WMWVNv05pPm+o8yK1abTdu/6yIvp+
         byqQ==
X-Forwarded-Encrypted: i=1; AL+hErEwLBwqwWeAOgAiWRr7wwII/AdaT3j8dC0Sdr4VMF7zWWGePMZw65RmlD0TOOGymCNzQakWN6VZCTk=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8kjz3NMCGyuOkoSKp3lgm+qeehwFLnqpZETzZBh0KlPpbpAtA
	7lOg8aQI4rfDFSlOF5v0PwaxmhqwkPqXMd5vMg+pZO2PhVvCsYlSwREwyDqCIgxIII3JZz0cTLj
	HsNtgxPO/XTiE62r8jqUrOYY2ysartYZTUg==
X-Received: from iozd7.prod.google.com ([2002:a05:6602:3287:b0:9eb:4e05:f782])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:6ac2:b0:71a:e0bd:ad07 with SMTP id 006d021491bc7-71ff0432afamr2508949eaf.42.1797444425102;
 Wed, 16 Dec 2026 10:07:05 -0800 (PST)
Date: Wed, 16 Dec 2026 18:07:03 +0000
In-Reply-To: <f7a5807c-a63c-595c-7454-88a11b11253f@linux.intel.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216040921.1060098-2-rathodpriyank@google.com>
 <ayJtUyhQTkdEKJKw@wunner.de> <f7a5807c-a63c-595c-7454-88a11b11253f@linux.intel.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216180703.3046975-1-rathodpriyank@google.com>
Subject: Re: [PATCH] PCI/DPC: Avoid NULL pointer dereference if Root Port has
 no subordinate bus
From: Priyank Rathod <rathodpriyank@google.com>
To: Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>, Lukas Wunner <lukas@wunner.de>
Cc: Bjorn Helgaas <bhelgaas@google.com>, 
	Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Lukas, Ilpo,

Good point -- I agree, skipping the TLP Header Log dump when
!pdev->subordinate is cleaner than risking a misparsed Flit log.

Unlike AER's PCI_ERR_CAP_TLP_LOG_FLIT, DPC has no hardware bit indicating
whether the RP PIO log was captured in Flit mode, and LNKSTA2.Flit Mode
Status clears to 0 on Downstream Ports once DPC takes the link down.

For v2, I'll check !pdev->subordinate first, log that the RP PIO TLP
Header Log is skipped, and jump to clear_status so RP_PIO_STATUS is still
cleared. Does that look good?

Thanks,
Priyank
