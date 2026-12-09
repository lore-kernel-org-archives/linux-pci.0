Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834885;
	b=Cz2IPZ4xQ9uhAuOwYuX2iVYtacAAMNro902ZgMdxRtRRcC5nVcHFuR1TiLtciYseInW6
	 QkKEE0Hk9R2Qj1jrIJhlbLYNb3JKMg5NcVcfjPYwrTq2i0xm8eOWNuYq1X7DHqCvapUOh
	 oFlj6sxDQMkyDBoiBHcTVj6NjE+LDEMTCQSzgMBYtskwbSDy0JEQ7PpU44+hAffsLEjj9
	 htEDMTjveRJUrY4SodFXcL+4AuYf9GZnbE6Io767VdnikxL3U/3pkE1YFW4lfmOs29c/6
	 AKsPnmt4ZaLMFlx7NpQppaJY+22ODgzmvJKPOkbX012c5g8qbVNbB2X5WM8WHoeN4NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Gr3RZJD9vmr40GM1RdT+UxA0WyBbTcckvl/tQSdltdE=;
	b=Bg6abHSV0m2+UZQrdDSuj8wY0FGFtnQSYWhd8QZT2zXBZF1jsGRlPmTPVdUOVw2ervt5
	 DEN8QXkOiIJL5BydJ3dDQFLHlevbMFCx4d8m6fjAPmqUpk6nUhAU85HT+W4KbldqlRoy+
	 0lTehslYgqsssh6ApLKkxEAp+/LcdcvHAVEhuIELl2WoUVzSMn/K6tU4GoY5ei8YZDxYi
	 5yJfsNPEIcRwtEg6PcIATnBoNjTxefkM0g/SGDJl8gAUzB8UhcmQu6Jg0TA7hbzulLr/a
	 +tQZMAKiVkhMTxb4oSBZFbBwoq+zBP9wqsdgsNef9NCoB8dkk8D3dqRJfqRfOdwyn8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b="r9VdTBf/";
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FE24606A33F
	for <linux-pci@vger.kernel.org>; Wed,  9 Dec 2026 16:48:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FE24606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=r9VdTBf/
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-716b58a4365so588062eaf.3
        for <linux-pci@vger.kernel.org>; Wed, 09 Dec 2026 08:48:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796834884; x=1797439684; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gr3RZJD9vmr40GM1RdT+UxA0WyBbTcckvl/tQSdltdE=;
        b=r9VdTBf/nQm5JPNVVy4FuE273Wfi9vCiOC7v2IL6PPm7o+RV+QRghsfciejPAdQrtc
         HS7kyK/GnK4fgC/BaACzduaPZLhOAF7TNus1O8uWPKxUPfsATgxwHeuY+/TFaObsAREv
         O++sPfkExOnBFdEQosVq2Sn7lM5IIVMWRmgPWgU1s32Sb0PSfL8RKcGEK5YL9Jii9nx2
         ZZTsx1gD91+BCTwioH4uAq/WCTSdwU9wQroTDRkMEK2zQ7yGPrAnEbnGZu5qFEtLnbXu
         ERJDBEfj3MmtxzfXUKxwReZ7/hcRTlXQNbh4SjL9ACg40PMFTlmsEHAS0zY1mIgssI88
         jh8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834884; x=1797439684;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gr3RZJD9vmr40GM1RdT+UxA0WyBbTcckvl/tQSdltdE=;
        b=DdQYVPX1kIbw5T4YaJLMylV4ZHs0vPeoG5YbwDr8imUYx1pjqe1e+5v7U6qjQm3r+p
         CYXtYcNQ4bIAQCTWItar2ZvsV2+MUBvXUDM0/l6oqu71OQsssn3k8OL2RMrM1Z2pK8J4
         X+GzBUZi//Y0mVOTkSD5tD0yUx1MYXxRjrjT/9QB6qT26tkxlFT78uwyQXCpJnCFtESH
         x3B0Uguk3RjvL3E4dk/5fVWtqfjNfYdSnLN9PytYtS0sI6UnzpM7b2sTMSaQWjhSHuWo
         HY50w73+VK/uOccRkpNRBocUOUc6J7o7Uavs4qDMlX7mDO63PcGTHoSrc01UDx3eIK2Y
         3fLw==
X-Forwarded-Encrypted: i=1; AL+hErGk3swl4LGu5Rx2+PMPKWsk+ZUflgkiWsHWHWI9v94xbVLSSEgKHTOwc1PQCd/CMWieCzdBi5wGmWg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8x8yzUbh5xmH0YgcKXUi3RWSlbskG0N5WoPpC7vF/yyV7Uqrlw
	umJ1k3JFo6EGmVcWHI9aPYHVQAmA5TYOQaibW7C4tM5hyatvKsbVgiR0NIh+ckhxir0=
X-Gm-Gg: AZFdTZc09gbO0e9lbtVPtBOWvbpLqhvaCkSoF0hSP/zq0dwkGlYLqzSnoMVBkCK02+R
	qcLJ4RBT50s6Cp1gAb+ZWEFZkTuep4oUfttzskxV0Y83E/i3YaFDcFiH2+CAygBnabVhnlvoO+g
	DyoYjsXw/3KD+IhJcJBUhAWWXMrwn0k8PvcBzhJco+hcaEyosmUKvcH07aMl0AvAKs5cUiTVXy3
	9/7FzUQgGCKTEFDD2gaGFhNYqCQsa4Pgy7SgKgxBjHf8MkctzVbNVJRIYEYClzVEpgmFVoHcSqc
	IRLTGKkyalbvDWutp6qEvUvgiaImxJ87e0LoaQNdSuoNy742bQe8t2uujn6EqfaviryswXvpScw
	GeFMfl6rkIk5y10sabDag/lwTiwPOBVSrNQdmvXl9mS8kaJlpK/zkp32bk+JZ63DhL5yMc5i6L/
	cFwVZYXYU4r9eE+FtjQj6D5V5WzlhfIWf3HCZ5nbWuO/nZftpo6NYAIuFgK11GYoxfQMRthOWjg
	M+hDE/BpXciC2Iih38k8ZAOPcGjM/Ofb7fPt3l9lQd4SlkJfe0PLmoXVFncee3iVCohY8HNWXoV
	nStu0iNNwyC200AUXqvo7MXFYV8QF1lj
X-Received: by 2002:a05:6820:c7c5:b0:6dc:e1c3:b2a7 with SMTP id 006d021491bc7-71c29a5cc1bmr1857076eaf.74.1796834884147;
        Wed, 09 Dec 2026 08:48:04 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d47aa27sm2920592a34.0.2026.12.09.08.48.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 08:48:03 -0800 (PST)
Message-ID: <3e591ef7-41a6-4171-a4d5-d8b4e18ff34e@riscstar.com>
Date: Wed, 9 Dec 2026 10:48:02 -0600
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 1/2] PCI: of: introduce of_pci_build_prop_ranges()
To: Rob Herring <robh@kernel.org>
Cc: Manivannan Sadhasivam <mani@kernel.org>, bhelgaas@google.com,
 krzk+dt@kernel.org, conor+dt@kernel.org, daniel@riscstar.com,
 mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
 linux-pci@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, Andrea della Porta <andrea.porta@suse.com>
References: <20261105212412.591931-1-elder@riscstar.com>
 <20261105212412.591931-2-elder@riscstar.com>
 <179665171109.82809.12982423677725704055.b4-reply@b4>
 <b41ae534-a4d7-4b49-90ce-19a5f23f697f@riscstar.com>
 <CAL_JsqKXYDCDQpYu-uimOHpXhdprwW80fEQrU4gUjeS+tnMDpA@mail.gmail.com>
 <axeNsj2UpTgSCjji@debian>
 <CAL_JsqJ8ZgZ3+S__TB1602s-VvEDjSbZfYhyiZCOYs_dSSNAMg@mail.gmail.com>
 <73a5a2e7-d772-4401-a2cf-479d8624c6b8@riscstar.com>
 <CAL_Jsq+xz6oywHrGe9evnh66ggCSuoGtRGfUZ7QL=3P2Px3CrA@mail.gmail.com>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <CAL_Jsq+xz6oywHrGe9evnh66ggCSuoGtRGfUZ7QL=3P2Px3CrA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/9/26 10:32 AM, Rob Herring wrote:
>> dropped
>>       in the pci-ep-bus node name for a bus that supports
>>       multiple BARs.)
> You will find that that gives warnings. If you have 'reg' or non-bool
> 'ranges', you must have unit-address. When there are multiple entries,
> it should match the 1st one.

OK, thanks for the explanation.	-Alex
