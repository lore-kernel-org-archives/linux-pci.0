Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797682892;
	b=zH7XFC8jbzTorMtbb/Fcu40ABHXN0FoapY9shffzTZR/XQ5tcQTSsp2tFb6DU2jM/oN0
	 rEYS1gq8DjYnYXyIHujFJwCNRYYmbQa13uzGaWTu0t6T/wZAM/hEjQh+aqKrF6DxkpP/t
	 CvmHTTHDEB8NNy+j0EBM8O38BwSyBDwg6xSncWXpKI0dPiQx2qv8Dps42klfqSal6i5O7
	 wzP59iuMMFA92UAB//uCnuXeO86sMSnMEFE+GEQYOpmFgeEJKzMIRziGBDFYdziRozM3A
	 +pkF3WLysi1IkVAIxb/TaaQTG7fK5TMEyzuhIQx+xIX4Y8v85hch02jVqj3Aq5hQNNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797682892;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=taqlvweIoSd0PjNeuG31Y96uWnhBGRBysKj3kn26zd8=;
	b=eDdMxSmzXjl2DVxqMlWFcI3PRUwsgAjO1WU0bqF7ma0/C0L0hLMU94ILx5EpL8bipc1t
	 HnT/Xd4UYaDBA1orf8s3BBzAybHpIkMI66B0aHwEjqGpErkj8gtKdHjvV7XZVXFtDd178
	 g/sokAF8U7Hu4NrejgZcuLbwuapGnSoRQ/pZ4t4Y0G73kcSTJkzvaIrxGf04k5/MgoKLr
	 fFy6GPUq11XHKGbdzK6EYx0lzqC6zsHxiDbqYehubkMKC9RZZzgKjR5CSn+Qxg2H3nc3p
	 E3FmS5gzcwGFlgMKWTCNbA++AvLkSmBn9JY4fwJaCMsNpBvZGXtuW89Fp5Yc36VA7Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QiB3ZCVr;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28CEF606A332
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 12:21:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28CEF606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QiB3ZCVr
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f47a86637fso15644705ad.1
        for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 04:21:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797682891; x=1798287691; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=taqlvweIoSd0PjNeuG31Y96uWnhBGRBysKj3kn26zd8=;
        b=QiB3ZCVrRZ28B+k7BINEozGVSLiTma+GAKCzxOPVaMhz6tLAtdSxFb42y8To21VTiC
         YdvpzUMcwEpp/2jWPS9ksOBUemFOFC7ssFJkBzK1UFiB9FU1sNYXSUKAa72B3PUKwGbM
         UQdVU1zbQpj4qmMzby9RmutnMvPw0SerwjIhRTdE+h/k2FxIUGuf+qQ+JIlyxNqcR5MH
         VyHTbMY3G8nS9aJgvY/g6PlAgSYMeULD1Y6W4jsVDFdNPkSpoi8EeTce5hJOI2rrNQ6V
         6PMRW36iOb8C59J4dvhFjqWgFLct3r9YlsqvbPogZhnDjvLFqJcPNN1j2gdzE6uJgczW
         TEHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797682891; x=1798287691;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=taqlvweIoSd0PjNeuG31Y96uWnhBGRBysKj3kn26zd8=;
        b=MDaxTQSzoZ5jjU3fLbuPV01iD0vw2Q0k3AqgBnRCkDuPJBmnUT0Ld1vJlQInt5L31Z
         cubDhMECsAwyJLGCQUfqEs9wFYwSM6uo+JbfMgnkYTfMreCfeihlWTlDsId2YEqO0saR
         bBB0pCM21ROvfzbHTq3lnEPJPOGXi4L+7a0RzaE8AgRRWDXPxiwPIzT6Yjxtw8keGuQw
         OwgxfcKWK0OicdlEA9lipmWP05TJJYSSUSO8x/rwexD43El3qnH6MkkruK6QPM9xwmwp
         swMCeNHV20J6mE9OQXIKZQsSS/3v4WdlnuOApptrMkz0Ues0efQLF4s5FGa+7gcq+DH1
         oHJg==
X-Forwarded-Encrypted: i=1; AL+hErGNMoZxnQdw42Oc4ejKoVf7QmhzJ0USEErH80upSf7L5Uv76vdUWRu680Rqp/zI5WQ2SgCNzzvBD2w=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUNFfUx2OANlurwMPk7kV7+tkZQND4O9m0MjmRnzB0P4jhumXM
	FN+sgF13NpSLIyd8FsNy+Ojr1FthzgfpwdtzuBRA8kAqIeehb+zE20Q23MDKmyJNo1g=
X-Gm-Gg: AZFdTZcgPBebNnok3IxprfGU2AAxOD/ooowFvFYzhhwe7rudJV1zPIBeVA88f8KWOWq
	08c+z+1jN0GLSCZnjfOquuYqjX3lVUNJVmZcvwp5FqzStIdFbJxDEa7DdMHbOnSy96UPWSMsS6a
	x/zFLEPKvee629krPCiDX89dysSAPP1saXTw1e2ogcrLUMn68QwsddUdD5ZJf7Ea1Cb7Pty0Suz
	oSh85tEF+e9qhJO5mmI+XErv9YVm0fGKS8ZG7yy5Yh7F9N05lQfpNS/Q7H+QvCx1azmg/s1XUL9
	ECJiLDP46ztKhpYYTrTtE8+yStd/sOlhGKzrYlhYAwYpI3pjdEsLfhwvwxQx9xjOAPasmIzrJVG
	pY68cM4HwJdaxY5KLTdXn/wfdAQl+7E8J09uEufM32S6oWdsSpz1j+0iBFYUep3gYIAsqxvnd+m
	NP8yhNNPA2njLUrmLAM3vxVF9vKQEtmQ/Ag5/gIU5ua2X9LjpG5qosSMQg6vEP7RP81fAVOil3m
	42KkVBO6zUCbcWQBkfNzBut8/xjkf5xSwLFrPqkAH8vMrqh2eqrq046Z9t/eze+xmN5+qkl7nK7
	ZIjjTXn5NcGN9oTwcWjgBV1dRc4tI0pFBlPxQMxapRrtOV+tJp/D15sYDe5uUftqNV6bCICDGBW
	NXZmZefNb4VjOzPqnPSs98T6SsEP1ZcFQjpYk4133n9PT+L4Z3l3Jq+oeYg88Pq0WesO5kOshXg
	==
X-Received: by 2002:a17:90b:588f:b0:3b9:4cab:8d4f with SMTP id 98e67ed59e1d1-3b9b654cfddmr1130193a91.3.1797682891344;
        Sat, 19 Dec 2026 04:21:31 -0800 (PST)
Received: from NV-9MNJ414.tailae2068.ts.net (2001-b011-2019-19df-e520-541d-525d-362e.dynamic-ip6.hinet.net. [2001:b011:2019:19df:e520:541d:525d:362e])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462928c5sm1184580b3a.51.2026.12.19.04.21.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 04:21:30 -0800 (PST)
From: Yiwei Lin <s921975628@gmail.com>
To: Priyank Rathod <rathodpriyank@google.com>
Cc: Yiwei Lin <s921975628@gmail.com>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Siddharth Vadapalli <s-vadapalli@ti.com>,
	Aksh Garg <a-garg7@ti.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	linux-pci@vger.kernel.org,
	linux-omap@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] PCI: j721e: Fix runtime PM usage counter underflow in ctrl_init
Date: Sat, 19 Dec 2026 20:21:21 +0800
Message-Id: <20261219122121.2657-1-s921975628@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218182747.2253251-1-rathodpriyank@google.com>
References: 
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On 2026/12/19 02:27, Priyank Rathod wrote:

> Hey Yiwei,
>
> FYI, this looks like it's already covered by Hans Zhang's patch[1], which
> also switches pm_runtime_get_sync() over to pm_runtime_resume_and_get().
>
> [1] https://patch.msgid.link/20261210101806.1932694-1-18255117159@163.com
>
> Thanks,
> Priyank

Thanks Priyank, I missed Hans's patch. Please drop this one in favor of his v2.
