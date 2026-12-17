Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797549699;
	b=y+D/Fh+jAM9+x3Y0j0z+NNqt88wQ97YmGO+/KBL0YRmvVkBkluMENYcOUKl8yomGGhYd
	 BdvbUL9hahdW/lJVrsXYVA3wpeJBmMCSlk6KhBhG0V7V7tUQQ8I7qeGvqY4nCU3tCWk8m
	 qi9MK0vn1TVh6Q5Nd3fAUUlB/fyeKsJvZkbhMGcdpwsrBEzGXO8GjStJFr0cbvLbHTPAB
	 B/z+1haljV4iFgfrWC98N6b4KH22I5syzq4EmgzYqRSzHV2SpCsHY6YK6BzyKRDg5Liv4
	 DnIYnnvgFIdh2TIToPtgRV4CpW8LVQC8LSvYBgHeoFN/VwbSNjX8hGXX/OANhN1i7/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797549699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=H9RHuiaI7mP7iM2mOyseCVPoqQCbYgj3832BFVjesik=;
	b=J5z2QBAznRovGprQmOgXKVDq/yyzp4gZ83bDdAzI2L39p66S4uTV7WGZuEP29AqOrASi
	 BTO8v9z/Fk6JFborEKOL49LDTx3duo0QAzRu427GkE5AgoXRP2gKAvkykjviu44qLr3YA
	 aju8iJWzXxlMeuF5XEMl1C92x85Qrh7a2cFH+TTQQEUOHpmOpxMsiTntanqaylzGIj3km
	 cX6MAp/+cT5beU+Tlh+8GXMqOZBy57yzkjtkC23zuQpOP+UGL0oyD1Dz4hilqtMbZtzqP
	 veoUmDbIdxHunAFDdz74icTrhU8mkLDcTe0/DlAdrfsuTNdb0QW4gjfrVGaiHLJrKbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zzWmt9Zh;
	arc=none smtp.remote-ip=74.125.231.135
Received: from mail-oo2-f7.google.com (mail-oo2-f7.google.com [74.125.231.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88B02606A32D
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 23:21:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88B02606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zzWmt9Zh
Received: by mail-oo2-f7.google.com with SMTP id 46e09a7af769-86622f4fb75so528950a34.1
        for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 15:21:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797549698; x=1798154498; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H9RHuiaI7mP7iM2mOyseCVPoqQCbYgj3832BFVjesik=;
        b=zzWmt9ZhYtOV7Ddkyozlr4c7kR4ZNycI7wvArWVFqZm5NcdaTw8OuuKgMFPYI5MjGX
         z9D7LObVStjuYSFJTwR0w+6XTnKBc4v3oX6aboKpNabOOHmRqhfAZaafnGiVdTN0I9SV
         lOTLRso2OaTN6o2NkIpH7+nLYYeWLNznD5P5Bf97j7l69FRLDHRRmHvdc79syr9ap6zM
         Kz0rZ2k1745cNJj8l4NpDPSB/LH75VaFr9kZId+4TeyRTR9KYbHYDAtnVp99mTB2NjuQ
         bqGSqhvBbxOZ5QsIdyy+2Ic+kxX7Lo+GR7Bev0K4ASlZMHBiLserEG2mAPzR+HCa0bhs
         dS5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797549698; x=1798154498;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H9RHuiaI7mP7iM2mOyseCVPoqQCbYgj3832BFVjesik=;
        b=V18RYZ5xu4jLkgu64+tbdkj7v44GTv7trZdgP4Mbce6amMFDhbe75ftfOt/zGO6VDM
         MwRwDvGj0+mhjzXcUNyv/DQGEH7DCweVj1isN646PRV6WGptNvh0KBUPY54utsSbxvcD
         ggNa8ONrl2AXirvEbiGvFyvuXcRsQmsuKYeay4EuExapHa9xA5mOEetsxCgxH37KmHCu
         kXJwjjSvUX3ZpBG5YOnH+M5VI2OcehId3/0Hnj4VkFOWUwCvqLZQWRtru06ErqoPA0Yz
         hcufIBOtKZfU0pU384bv4vFJoVp66lYM8OTgcJXBwphrVMNN/XYnq7rQC6oNiiF4etFy
         oTtw==
X-Forwarded-Encrypted: i=1; AL+hErGUQIEGCYV1dgW4HSgRJlxJjlcmW2ZNGSAris8IE9Vaen9ahTwM2EXsWENKuWzEK+XTNU0t1+rDhRk=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+NWxVu6f2c8WW2c0LW7suawgaFMiMzBEgwI3/YLsga58V+Ias
	IEQquHfKqdCPRfnUEwu2b7VRCvg867gav5hIxjszkVkFyVdDh/bbjzdA
X-Gm-Gg: AZFdTZdrQOBoxQb3X+02cvRbBYe+HuatxJsaXS9KbF7nStq8DfLNaJioUg8KCG4KCIX
	W7dpNIROXBLAv5gBh1CB9HY2MQsYgWdSb3ZHV5Xs93WCMQ8eGQIsxopTcXUAyntl2RrWtb5tk7K
	iklqwg9goXWpj8i5maG0IYxa6vq08OKIa9L3N4pCS2LSJvLEETP2TxozJ1ZrWhMBHztcTxz/aVO
	Z4JzxygQVgXQUVG2WgD25LXjdXXgSqMxRi+FhlnPMgnWwZmuA2kqV01/Yu0gi+bnR72Vn2gVJsP
	/eEvN2fl+WMDwMkZdoJtfCmzWnnv8K4xQlsYEpKBBi5Ex7K//N67PfOzBK6eCBCeYro1UwJAhN2
	RmU3AMjdLEuDXFx20/OUYMEZoP4oBVOB0bHwNiPxIpHmRo8/B74j8JePbRRiYOvgHxgHT7ZTawt
	prZv0bf6MuidwI4rbuJr4S579vjC3iiVTILXcHsHOTwUjPvHlMivmRzZzTTxmsQRq34RXJZKkvr
	H7rmILJoLLnxcQDQO7ri7CqkKQPNVNRz4AMKgnx954t7nm92QYE1FThN5W0Ml85ulThIeq/eLj/
	8CuIfQydgnv/VMxEbACBunxVdhXav1WFErwSgSmHConrJw80Zogpds7vtitlpLkCltA=
X-Received: by 2002:a05:6820:5284:b0:720:ab02:c5c2 with SMTP id 006d021491bc7-725dde2b1d8mr2144745eaf.31.1797549698457;
        Thu, 17 Dec 2026 15:21:38 -0800 (PST)
Received: from ?IPV6:2600:8804:5716:d800::591a? ([2600:8804:5716:d800::591a])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8659617e1b6sm10035223a34.13.2026.12.17.15.21.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 15:21:37 -0800 (PST)
Message-ID: <a207123a-197e-4dd3-af21-2097080c6f11@gmail.com>
Date: Thu, 17 Dec 2026 17:21:33 -0600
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
Subject: Re: [PATCH] PCI/PME: Handle PMEs without an interrupt on runtime
 resume
To: Priyank Rathod <rathodpriyank@google.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, "Rafael J. Wysocki"
 <rafael@kernel.org>, Lukas Wunner <lukas@wunner.de>,
 Mika Westerberg <westeri@kernel.org>, Lyude Paul <lyude.paul@maintainer.cc>,
 "Derek J. Clark" <derekjohn.clark@gmail.com>,
 Mark Pearson <mpearson-lenovo@squebb.ca>, Timur Tabi <ttabi@nvidia.com>,
 John Hubbard <jhubbard@nvidia.com>, linux-pci@vger.kernel.org,
 linux-pm@vger.kernel.org, linux-acpi@vger.kernel.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 nouveau@lists.freedesktop.org, stable@vger.kernel.org
References: <20261217-clear-root-pme-d3cold-v1-1-c3f824b84340@gmail.com>
 <sashiko-outbox-274606@kernel.org>
 <151ac8f7-523f-420a-a952-275258fdb9db@gmail.com>
 <20261217180611.1137866-1-rathodpriyank@google.com>
 <b7f82a7b-d37a-476a-a822-e520f4aff31c@gmail.com>
 <20261217214551.2086490-1-rathodpriyank@google.com>
Content-Language: en-US
From: Ryan Brue <ryanbrue.dev@gmail.com>
In-Reply-To: <20261217214551.2086490-1-rathodpriyank@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/17/26 3:45 PM, Priyank Rathod wrote:
> Hey Ryan,
>
> On Thu, 17 Dec 2026 13:57:49 -0600, Ryan Brue wrote:
>> I did have to clear it in a small bounded loop, because the pending PME
>> doesn't raise an interrupt here. If Root Status is 00030009 on resume,
>> clearing it once gives 00010009, the port's interrupt count doesn't
>> change, and the port keeps waking up. Clearing it again fixes that.
>>
>> One question though: pci_pm_bridge_power_up_actions() only runs when
>> resuming from D3cold. From D3hot, could this lose a PME that the port
>> reports on behalf of a conventional PCI device? If that matters, would
>> you limit this to D3cold if it were you?
> On 0x00030009: bit 17 is PME Pending (PCIe r7.0 7.5.3.14), so clearing
> PME Status once lets hardware promote the queued PME into bit 16
> immediately. Doing a small bounded loop under data->lock makes sense —
> just re-check PCI_POSSIBLE_ERROR(rtsta) and
> FIELD_GET(PCI_EXP_RTSTA_PME_RQ_ID, rtsta) == pci_dev_id(port) on each
> pass so a queued downstream PME isn't swallowed.
>
> For D3hot vs D3cold: pci_pm_default_resume_early() already sets
> port->current_state to PCI_D0 before pm->runtime_resume runs, so
> pcie_pme_runtime_resume() can't see prev_state directly anyway. If you
> want to preserve conventional PCI PMEs from D3hot too, you could call
> pcie_pme_walk_bus(port->subordinate) under down_read(&pci_bus_sem) right
> after dropping data->lock (guarded by `if (port->subordinate)` since
> RCECs also bind pcie_pme). It only touches non-PCIe children with
> PMCSR.PME_Status set, doesn't clear port->pme_poll, and avoids any
> async workqueue races.
>
> Thanks,
> Priyank


Thanks, that makes sense. v2 clears it in a bounded loop and then walks 
the bus as you suggested, only when a PME was cleared. Resuming from 
D3cold already takes pci_bus_sem in pci_bridge_wait_for_secondary_bus() 
and pci_resume_bus() so this doesn't add a new kind of nesting. I'll 
send it shortly, now that I've tested it fully.

Best regards,
Ryan Brue

