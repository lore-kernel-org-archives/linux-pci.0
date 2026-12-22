Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797969775;
	b=YQV50BVEUq9UbD60zfVHjTW8BGzeeE+P7tUR7dflV3NToomgUMlZtQfEHwRrw0ojSGjf
	 65V0T3BCFmT4UNMj5Vy6qvSK2wlDTuzC23OC8wFbBUHmO0Uq011j2NFkHfcNzWQK3CJ15
	 TuXUllFaQxHTsVKn89D15aCZwIUnSrCdmTXceb7ZvyX09aKWYeatfTk86gbDCfUYMpi4r
	 0hNzbuFix0Wmy+nMAKBVHOxjbowmWSKWBiWuwYlDKBgViM4jFkUm0FA4ft5VGDaxZA0Fs
	 Iuv9O7QIgFKIJgIMc7kyx2mRXnbDcvKzIN5DbHsjhcYXayK8Em58iNFyakU+2AZRxvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797969775;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=iTNCCs8b9spWYTzaxbqHMZLjcTIFnt7gfLNu30HfBLk=;
	b=5fVy/Mwa96TFZ/uwrRnnWmeRkxkKSev+ZuTJPbFP8Em6diWz32LT+LmQzLe/GbyaauVz
	 nCHJRjw3bpGmvEcijrXnN6eYfQcoVvlKmbuSFDdwWUvec0TSSXbFOf53EOwU8Ur97gJYA
	 VgPdbfc1eBMD2DjEDMb6/f+znOFqRRlJgO4skJZo6aMB/ON+pYq9MBSLQgUrh/BdVkKfL
	 tza66uQpfL1ouU6WLAQkIG1aLFhctcoAgrRO3V9cQC6X2hVa6RMZODDS0GQai+6qektDt
	 +wkJc77FQlTqMsU88/IwU67Dcmg2GJiaisgbbhtwHAwBKFV+xTH47iAS62nTwVxnHbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gHZdniSm;
	arc=none smtp.remote-ip=209.85.210.200
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52A34606A682
	for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 20:02:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52A34606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gHZdniSm
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e410e4b8adso943193b3a.3
        for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 12:02:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797969775; x=1798574575; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iTNCCs8b9spWYTzaxbqHMZLjcTIFnt7gfLNu30HfBLk=;
        b=gHZdniSmu8GFsBnBVqhN1Hpg2sZiYvwpWm2004Xsu1VBZgZqFlBEQc1OZOKrgKsrgZ
         uj9jhGX4mCQlZL+DPhDwOwSs24CWkE4ZN9H0p19mQ32iswLWOksJQB4Z3rgfKk4rBg+H
         Z9y5aqbvtMdJghZRIpIDo1W1HhB5FFKBmofne62uapslJF4ftG2zdbtVD+USeMzb2INr
         IQYKQ3C187mu5bRiv8x5sA1yREjTwXTfa/gJZauQz6rhLKEbMgY+EikA4eyHUu0PuZms
         slXZn1OIPziAsFmMtMEaA2uBwuS6UuPDq4p3pFSL66Srxl/wijYM8RkbARf/YchdEUbz
         hhuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797969775; x=1798574575;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iTNCCs8b9spWYTzaxbqHMZLjcTIFnt7gfLNu30HfBLk=;
        b=fwW+tmp3krR2eRyICugwfsw3sOUAHDxLOaafdJ6OIEjozrpeKUiHrh4xTFq8k2P7Jt
         vFW0qluyIZ/twg4Z9iKeTt6eowrWWDbrDatgHfyehu2suqo0B1OWILdLr7+XMFqx6PCY
         RAO/oVi0CIJacLKE+QRTpgvlm7cFv7OdXhEmsl3mpKEA2YsGSfZw07dxTNiGLt4CzTlw
         SwbZN/luazhbng5rDfUQgHbuoxz7i2RwUs3D2vQR6T7r2NBdAGaHY/R45asUlgZ0NiQW
         8wujY645O4wKKfrTgZQYMz0rdrJKxwLYLGd5oRqio43rvCzw80T0ptjdk2SympSa+Nnm
         3x9g==
X-Forwarded-Encrypted: i=1; AL+hErFfx8Eaqhy97SMGTD3kcnSvhOkFs4xPuURHqzNU8kztCoJiiyxYqnVBy4430nt8sBemMEcLNITmshg=@vger.kernel.org
X-Gm-Message-State: AB4q+uER8WWPXgIPQnm6i3fm4WBkT0HX87nCvK9AFwNiNpuusja07edz
	84BZFxW47CudPFfhvdUrHCRLldQTRs8dp2qrqoiaIXyr8wXVF/0oA32FTFYfNpDxR2MQE50bDI/
	Rdd9wAApaZ+azkg0yWHnk+0A6xCk8wKzSDg==
X-Received: from pfbkm49.prod.google.com ([2002:a05:6a00:3c71:b0:8df:db1a:5acd])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:94c2:b0:886:458a:42e9 with SMTP id d2e1a72fcca58-8f274e28100mr2595588b3a.49.1797969773974;
 Tue, 22 Dec 2026 12:02:53 -0800 (PST)
Date: Tue, 22 Dec 2026 20:02:53 +0000
In-Reply-To: <20261221155332.92609-3-sieberf@amazon.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261221155332.92609-1-sieberf@amazon.com> <20261221155332.92609-3-sieberf@amazon.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222200253.437824-1-rathodpriyank@google.com>
Subject: Re: [PATCH v3 2/3] PCI: pciehp: Return -ENODEV if Power Controller
 Control can't be read
From: Priyank Rathod <rathodpriyank@google.com>
To: Fernand Sieber <sieberf@amazon.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, Lukas Wunner <lukas@wunner.de>, 
	"=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, Shuai Xue <xueshuai@linux.alibaba.com>, 
	linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org, 
	nh-open-source@amazon.com, Hendrik Borghorst <hborghor@amazon.de>
Content-Type: text/plain; charset="UTF-8"

Hey Fernand,

+1 on both findings from Sashiko -- happy to add my Reviewed-by once v4
addresses them.

Thanks,
Priyank
