Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796838039;
	b=zMLKE5ah1Ahg48WQaAzPQCaKGq6uaAKaLGk7Z+R6AbMYJn5R607h4UfH1tSH2NGDdd/D
	 gwRlZZIDnqYFy8olwt5q5ZFr1qgrc1JspkuGuHZzuvPYJIXh9E1FsXEpKtlkY6vO9caO7
	 snJdOGAvsMBHzVIqPhdGfPCsvbky+Bg+E1KYjp3KOIq1FzOG+jHIE0kSWe8KJxyhuXqyp
	 UAlIQjLtDyXqLMTe0vbyq1BqI7YKFbNiVuJyKJnkL2ClJ8TGL89ED8IdsLXVB58m+5prI
	 3bRRU23ffgQwoNE45lCvTtStFd8OOyEa7pYdygVbn4tg8mARy98gUVDpNeyANcOg2oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838039;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=7wRI3FuE8xdow4xCfssu/alvLe1lMgGQ8FQNMN9n3GY=;
	b=CkRZg1HZKNyo6EoFvabIZR8j6ywMuHVByYvh3oerQjDeCH2/7HfTOt7unk2i/qnn5VeV
	 3VYUMUWSRHxdU6hgQuH2gr5wc5HjAkgkkbmiyFmu0Qe0JGFs5qijTSFEsx3Kx24eZ2LIW
	 zaS/vYXQbE6Cxbll6rgDttNgBU7Ak2WpN5qtg0V+KNG3QG3lXvJgtZEuUCk37mUIVQyuC
	 y+D5OAYyMXqHjVzI0SxX8y5UPIWdcWqRE9iACJ+MzobuLmEwN5JUnmImqlqoRy4WxHVVd
	 hxhsjNjRKM5kM18tqXdVMVn/cS7RDDCHFsXx6nKwc0OSdACs8XE0jU2BHwFtAd+DzSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=YVo+wdtP;
	arc=none smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD2B5606A32F
	for <linux-pci@vger.kernel.org>; Wed,  9 Dec 2026 17:40:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD2B5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=YVo+wdtP
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-70b875f6f13so1063969eaf.0
        for <linux-pci@vger.kernel.org>; Wed, 09 Dec 2026 09:40:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796838038; x=1797442838; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7wRI3FuE8xdow4xCfssu/alvLe1lMgGQ8FQNMN9n3GY=;
        b=YVo+wdtPxfS3MbhS2pbF0KpdIY46TpPzn/G7x+oDSI+YB8UiaKVMntf3BesUErSNfY
         Qxe8i+Z5so9ZIq/2Tow6P6I4kqraBp8l56jRR2SaqnhYLwNq95BFVtiGJ5vkvgn53wA0
         u4XeKs5+B6WhdLNXLi86VQvfODZ1aezEB2FchGzPzncrUPBS8hMg+badr0xG0FA7WknI
         UKoKErTls8Am6Ih+u9c3ArLd/0ZN7o4Y9ZAe4CShaWos3if2MI2e7+5jbUr+sKXE43Dg
         NPeS5deZmJC4iaSI0rAIqwwana0CD2LmSSsasigtpSf9IUKKayKpF6ZiWkoy7W6SY74W
         JR4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796838038; x=1797442838;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7wRI3FuE8xdow4xCfssu/alvLe1lMgGQ8FQNMN9n3GY=;
        b=u/+ryJOiUXMoVvBmU0JZIknpOxQJdOI90FnLf0J6jwb+jGB8wFBAFgfeLiP20kCZlV
         m2wP+/fVO01r3LvUqU+gf2v+UK3GwAp6jcs9BQ2p/QYmneYnMNrkx43pT9KW3oZMSTMQ
         3vuSiyhgnlfRY/z/7j2D+xGvVdfH8YM2AhQM9fmog4xIUVHm/6Y+cLAmqT5hN8Y+/3KQ
         O8NeNUxRIzHpEDKTdY+wrW54XhXuqU19Or0izcJSHRH1qTerIHz+H7IihU96dA2ZBGk3
         E8Mh0Oq57GZ+rj9mwfAZssP5LAqQXRuSDQmp8o5BUjzj1ECSwOOtv594GWcayKg8JXXc
         v9cQ==
X-Forwarded-Encrypted: i=1; AL+hErFtFEa3MxqPaTG33iEyJLOuvQGaXDy2wDVewp4ZayhR0qtJuZezdjdROe6NrPeCgU8jXtOqWcpLfYE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+VK0vOByjcHyUNDpPHQTQ/SPDrVf4+xt1jpMYAer+OzC1sBDEx
	vSiiX7gFJ/JQOQwvD+dA2f1HoRQDxdxn3jumkPwcPhCZm3mfy8X8A9ESnEjrlPQ9m3w=
X-Gm-Gg: AZFdTZdRh8b0hINPBv/+ZbCMWya/8z9Uph66BR/L7cHuEezdu9IAeFlHRD7qIZTvoI5
	yEQjKOQTAvCKzny9AYwbgm7rEHxlWD9q6nHzOoPPITFR4rfqImHxchBwDgAHpReUb9k9/KVG11k
	4VSliHUX5zM/tdD14pbWYah6VMfvcOP6By8DpoIAJ6aXAjGK0Wa+lCxccVjRDwuE3zb5YgjYP+O
	W5UX/AN4FMPJxwEyzMLqzpadZUcMSat++akfMvhEKQRR5qVHudwq/V8FRd6qRO5ZJfjk+BS1HzT
	52q0EUpQCYuOsYhmiVv931LAjP8++cY7Wnj9ma6bUBwPVIxIE5CD/XZW7yNgH5jwj/VxnYueaBj
	BKz+aBiQqPOf5WMUvLZQ9HHA/ICCCWzUF0t5CjvuwCOtIhxje4lMIGKPJ7RJEPOvLFm23ZBAK0S
	gJys7UQ2FuKrbRVv1DlPsRJmsqz/78Ax1C5AqrI85q1YYvOmv3+Nrd4k2YRuKh/NktKdFaWc7yx
	eImtPxXdPeLVcv5e0h4Fiq085Neopsjjf8UkGSviBbCRGDHOG5ivkzImVxxkH2VLd2PbgGk1HiE
	sTeBKJf0QHLNazEVIAyD9cOq6CcJuNY=
X-Received: by 2002:a05:6820:7087:20b0:71a:f583:67e2 with SMTP id 006d021491bc7-71c299b7506mr1878149eaf.18.1796838037899;
        Wed, 09 Dec 2026 09:40:37 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c1038851sm2383534fac.12.2026.12.09.09.40.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 09:40:37 -0800 (PST)
Message-ID: <810a0313-3f93-406f-b4e2-8a34294e95d7@riscstar.com>
Date: Wed, 9 Dec 2026 11:40:36 -0600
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
Subject: Re: [PATCH v4 2/2] PCI: of: introduce
 of_pci_update_endpoint_node_ranges()
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: Manivannan Sadhasivam <mani@kernel.org>, bhelgaas@google.com,
 krzk+dt@kernel.org, conor+dt@kernel.org, daniel@riscstar.com,
 mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
 linux-pci@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, Andrea della Porta <andrea.porta@suse.com>,
 Rob Herring <robh@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?=
 <ilpo.jarvinen@linux.intel.com>
References: <20261209172420.GA1662172@bhelgaas>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <20261209172420.GA1662172@bhelgaas>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/9/26 11:24 AM, Bjorn Helgaas wrote:
>> But maybe that can be addressed whenever the need actually
>> presents itself?
> OK by me.

Great!

I'm working on sending one more update on this series (today).
The main things I'm revising is the descriptions, including
the subject lines (as you requested).  For now I am not
planning to revise the pci-ep-bus binding.

Thank you.

					-Alex
