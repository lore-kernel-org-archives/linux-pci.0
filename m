Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797615476;
	b=yQ7skZ1vtQJycBuQaO6/goY62dtVqz9HlGEVo2C2j7VYTlEvyyq547LjeavurR6Bnc1x
	 SBOW0X/kvdU8CDdnTJyyHopWw0AFdYUC23m50XhJWFpDYSWpmIAnEO36PEE6+aK+060os
	 o6I4QBqCc2PRRdr9F9Ds94iy+U6PvnKE3tyTeTaWgZ8yx5JIjsLzf/2EsrcAlHgZcBnKd
	 S+HpRXKAKUD8X2rwwD4L+j5vX5FyCHfkTBFanLCmdbHfiYapgBdCAZdXm5c2E9dBAP3GE
	 dXzis8ucA889zGIZQwPMh4EPrFTggwVaq3eq6DgT58wYbAtwpFOZvawphTXfANydHCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797615476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Wxij8UoasxR1pPWG2IQ+aayDBsJ0tjizETEHYYHi6XM=;
	b=y7SUva5VOEIFIa3+X3OX9W4wITAE0GEMBZzz6eaMyMQlGU8PmGxIvDNzO0AIT1LF4RuT
	 UGLbmcWyQ6toL8qWVJata13hK/yfuUDFzxYuMry3q4vkZv7eELxj04QOjE0m5NliuTkRf
	 OzdpAhBYKduvxfPj0BiU8twOtbNS7TRNeCHP1anxayIMYacBGOIWX10Ws/vNA0WE+TZx9
	 IJOiiFWYZiW4wr3kPmMljwN/BOFaCta72nPQG3ZuxARr6pnoE9Ez/haq7l/7i7BgJ5dk6
	 f6SPImBlI26O7LVmvxU0kBEwvHsP2SVvFnzEBZKvvHnYyzEgaROEQjMycfd44nfT89w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QmJZmUaA;
	arc=none smtp.remote-ip=74.125.231.137
Received: from mail-oo2-f9.google.com (mail-oo2-f9.google.com [74.125.231.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CD86606A332
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 17:37:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CD86606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QmJZmUaA
Received: by mail-oo2-f9.google.com with SMTP id 006d021491bc7-71bc47a6759so707907eaf.0
        for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 09:37:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797615475; x=1798220275; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wxij8UoasxR1pPWG2IQ+aayDBsJ0tjizETEHYYHi6XM=;
        b=QmJZmUaAsZHV+zz/LAx5y/fa4shL0ynNd6J2d/jjQsNM4A7MRh97P+X0kK5QQzcRyU
         3a6a74EKh13iDuuRKkv6jRTZLjie4nzLvLAPw60rUPWEhAzVaNhvRxi6Oiwnig+x0qVX
         blByUknMi85wNXzoBwZXpSruAlFLRKkmbBOoOoYdk57Rxq7g0R3Zfw3vAJxEQ4CiP3zh
         HdKj+sWrHld3RYZ3df6GK5soqCE3dEptbu4wxHUoPt/p5uWhc7ZNBshBz0ncu7WIpy/b
         LVflpnk8xCn5IpmZ/bOS7KgF3N7iGMTs/aeoaccnWatlRzJzhioghFJf8mmXh9gjX6Th
         zd0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797615475; x=1798220275;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wxij8UoasxR1pPWG2IQ+aayDBsJ0tjizETEHYYHi6XM=;
        b=dBTt9c1IwCSliHuG8BYxaQ2CtW70DvM/VO5+oO+BrlBbDBKIpTEVAKXD7VmokVaOS6
         BOpshRu57YgjB3dKnV2aH8tzc9j3PWbw2eFqEQJ8Y+I54zLiUQD9duyGlbf0t8rcm/Vk
         cQ7lGZaJ96aCejwD3B0k4q05DLrsRK1xgWEb2vI7rdVPUT1T+wXanhijT8GMxwpZ3l4B
         /HSuydU8hqGAMyyzTfxv62CTejHnTEe6E7e9NF+oKbYRqi7HPAO1x7lXuLimmHw97xLu
         vsBnfv9yMeq9W0f4RxaV76uUXA8sXBsceklYoXrQGGMgyRDtP7FY17G4O9D0CHC3f8X0
         IVWQ==
X-Forwarded-Encrypted: i=1; AL+hErFNmQYvwU0+wKnkhTBGwZZmQtZBVJb/tZWAlYI+tohmJu1o1b3jROnCafUvJSrg8IXijMavrZg7H7E=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvHJQadJnya5dIq/7Y5yhhw5q+LxW7suQqvHtNKD+2Y+nM8gjT
	n1mIZOsZEusIUnIZcaF+ZlqEllbcjBEX7Nc216djHWnateKlAYczI6rG
X-Gm-Gg: AZFdTZcz2RBYxTEmMZlI60HkJp0GVww3u5O8TQta43HHRN39H8dovl+qHH7pyUA5wrU
	SFS7CnseYyvorkf7xn523pX+jehQgqHwW2lx7763Nc76y63zNPzjHDpipGSrRwp2Y8dL9iiFwXk
	RK5ND6tsWJxeZ72bGSusuzJdmc7timl8Zfum0YL5EC63AyCQ58MKyEFgtO4b2DFK9V51PGM1Rfr
	LisIUhLa8KABk93IuIsdMaw2sRo+fT9kM2eSMZMAgRpyBrIlGgvN5dtYLeGn1r2Yo4RjYmLChst
	90Cj7dgOi/LahFB9QMSSrPZIx11+EQZa5rAmgbNYPJsOXzIughoJGdxgDblOktFWQnOLYwWoc7z
	gZQyVbEVoi1MhE4h9JeJy6CQvuWp4K33t0UapRAtHwxIzsk5WmHRfyagzD1bX4+/76X0jJYavUS
	pLdmg8CIweaFrE4py47F/mzKVnK4B+u8WBFY9rVZnuDWx1ita+v2Cym85+XYNKJGtNk8gdeTme/
	M9PFW5vn94035WDPS6L4i5oM99lPjR8593nsKp5Zukfighb09McL1mCvHgOuLvvB+lIdBVBlPZK
	3+g1DkqR+POvn8A+O2aGrWe/wBswmRGCiG+1VITuNIOsDc9e+BGFR2+XmBiz6loQKb8=
X-Received: by 2002:a05:6820:150a:b0:700:52ae:7e4a with SMTP id 006d021491bc7-725da69df0amr4084215eaf.71.1797615474709;
        Fri, 18 Dec 2026 09:37:54 -0800 (PST)
Received: from ?IPV6:2600:8804:5716:d800::591a? ([2600:8804:5716:d800::591a])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71dfa147cfdsm11226863eaf.2.2026.12.18.09.37.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 09:37:54 -0800 (PST)
Message-ID: <c5817930-2cad-450a-a7dc-48889b9f5eb9@gmail.com>
Date: Fri, 18 Dec 2026 11:37:52 -0600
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
Subject: Re: [PATCH v2] PCI/PME: Clear stale Root Port PME on runtime resume
To: Bjorn Helgaas <bhelgaas@google.com>, "Rafael J. Wysocki"
 <rafael@kernel.org>, Priyank Rathod <rathodpriyank@google.com>,
 Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Cc: Priyank Rathod <rathodpriyank@google.com>, Lukas Wunner
 <lukas@wunner.de>, Mika Westerberg <westeri@kernel.org>,
 Lyude Paul <lyude.paul@maintainer.cc>,
 "Derek J. Clark" <derekjohn.clark@gmail.com>,
 Mark Pearson <mpearson-lenovo@squebb.ca>, Timur Tabi <ttabi@nvidia.com>,
 John Hubbard <jhubbard@nvidia.com>, linux-pci@vger.kernel.org,
 linux-pm@vger.kernel.org, linux-acpi@vger.kernel.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 nouveau@lists.freedesktop.org, stable@vger.kernel.org
References: <20261217-clear-root-pme-d3cold-v2-1-0180141b1de2@gmail.com>
Content-Language: en-US
From: Ryan Brue <ryanbrue.dev@gmail.com>
In-Reply-To: <20261217-clear-root-pme-d3cold-v2-1-0180141b1de2@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Krishna and Priyank,

Thank you both for the reviews. Since you're suggesting different 
directions, I'm not sure which one to take. I'd like to hear the 
maintainers' preference before sending a v3.

I tried Krishna's suggestion, and added a DECLARE_PCI_FIXUP_RESUME quirk 
for the AMD Phoenix GPP Bridge [1022:14ed]. It clears PMEs that have the 
port's Requester ID, and waits while PME Pending is set (bounded), and 
leaves any other PME to the PME driver. On my 16APH8 this does fix the 
problem, the dGPU stays in D3cold, including across s2idle. When the 
fixup runs, Root Status already reads 00030009 (the stale PME plus 
another one pending), and it clears both.

Priyank's concerns about the quirk are fair. It would apply to every 
system with that Root Port, and it doesn't synchronize with data->lock. 
The port only uses its own Requester ID for its own PMEs, and it's 
resuming anyway. So on other systems, clearing one costs at most that 
wakeup's accounting. The race would have to have a real PME queued 
behind a stale one at the moment of resume, and that PME would only be 
delayed until the device sends it again.

The alternative is to fix it in the PME driver under data->lock and give 
anything other than the stale PME to the work item, as Priyank 
suggested. That's close to what v1 did, and covering the suspend 
interactions there (a runtime PM reference, flushing on system suspend) 
made it noticeably more complex.

The alternative is to fix it in the PME driver under data->lock

I'd like Bjorn and Rafael's input if possible. Would you prefer the 
quirk or a fix in the PME driver?

On the pme_poll: as Priyank said, it polls the PMCSR of the devices 
below the port, so it wouldn't clear Root Status.

Thanks for the probe() note Priyank, I'll fix it if the fix ends up in 
the PME driver.

Best Regards,
Ryan Brue
