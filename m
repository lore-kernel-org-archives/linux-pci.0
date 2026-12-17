Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797537473;
	b=B7naYW4OQSvmmQXBah1XOMqMcgX3lerkQjEr9QWiGaYJrL5XzRAz5xs3eAgh8DV2DoCW
	 InwvCAdMIc7Q7HW33jRgeX8LORpklqoo1ZaJj6Ek2AjdU04/N2UecNMk/dgIx6UD0KVGQ
	 qVfd54xqbzuUd48Ejvr/TTMBxkqzPW7p00z3oQthGF4Q8ajC/0ngL5NcwzKl6MWCiVkC1
	 qh10zIZZavA1jAlmJ/Htd/Aw7R9TeqD9a+QOMl6Vir2g5eIz4x+JzQToss1Uh4awk5IK7
	 NOIiXRFiWmEPZJ5URnFtwe6BMZgthreoN150i81h9J5/u86WjuHwIAffAvFlusFguvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=1n4FTMExyvnfb0o3l679uGXg5+Rv7zs5mVpf48T+4E8=;
	b=rzMVpMxsVEYoe64/lCeOUSUwm29e5vqcYjoPMkTl2TsC5P0rGGFj62ga+SzF8J9O7QEs
	 1pXFhor3ZM1NZTX8vojP5n/0ADeuKZStccZ68YLZTTIXe1kbpIrF7IMQpzze1ZAK79Jfk
	 ibn+JIvukbUlkkLwYRyjOG0rIhVnb/tAehciKX6JbzBR8d/JD70TFq/vW2wcxO0bWKcQd
	 ad8fDpBAUrzNuRFosMlir3EGYCRf+VzMFDN9SZqddf0ZOyCgCi7L+1hXNv5jAB89LcgEv
	 QsXu4t3qH5cOzEzFZ36wLBleuKqBB/TvpdPlZb7EPbtHIceLRc65R0rstzgR8+KxJGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vQcg26Tn;
	arc=none smtp.remote-ip=74.125.231.139
Received: from mail-oo2-f11.google.com (mail-oo2-f11.google.com [74.125.231.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B5F4606A329
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 19:57:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B5F4606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vQcg26Tn
Received: by mail-oo2-f11.google.com with SMTP id 46e09a7af769-863208c7496so344594a34.0
        for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 11:57:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797537472; x=1798142272; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1n4FTMExyvnfb0o3l679uGXg5+Rv7zs5mVpf48T+4E8=;
        b=vQcg26Tn5r93AzolL5glO6xa2zr4kynr/GGwltj4f07tRjMqwdqm/SiLEmxCmTtnuq
         QTwl3m7SZ5f1leTzAP0s3m81XnQ9XPdh3vQY2j3borR04wAytC3IZe3pZP2hf8OzycC9
         MPNfpCYmG2CPf8t2me7HXRIAckIeVd2vDiaVzE0xcQN5mmBoVHK3Ybb0EFJw2weaphZe
         eSve/uWObyWh2oB8VYfR2scCYdjmoqgaAHCUqUmr6ptUU7RFGd1hwW+mEml17RPgPeC4
         pvDQAbytwawd0syS+cRBVEz+i0avQ5KEUOwOHh71TY2YkW/8tId8v/nhCPuEgKlogaiR
         h0zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797537472; x=1798142272;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1n4FTMExyvnfb0o3l679uGXg5+Rv7zs5mVpf48T+4E8=;
        b=euZm6VGa4ozm8W7oDDZHHYaGoUcz0JBLCT7yVMeVi0dJPa4LzuGjuMB5XwOpW9lXMZ
         gcBvybUFUvcttsxucCvVi/e0+akEhdTNgQUEVpy7/GMtSUi3piR3sLyzw0DSWjBtY6Lq
         wBLk6IVi3IS0uUSeXvqHHOTK8WLMgV6VbLcpEpNVpK6ckTdpuKF3jl7hbDHtumR43oxv
         n/7bqvqvoAmtJnnVPBZQHkwEmQM6tAf069ZRZdIFMZYj6vRVTZL8IFdObOyA7uL0+XHv
         vwa38q/J4ym2h3+NJ2qwLGZGvGoZ3sF6Hz4WizRmNG2iyKIyWeGjRY+uDeMiNqdzLqdJ
         mwaQ==
X-Forwarded-Encrypted: i=1; AL+hErEugro9maAExEz9AtVH1zqT9gdhzTPzVBCX8y3MTxgw7SWzQrcvS5LKuIpCDzj3l7smhnMTUi7t2d8=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+r0Ypr3may//vMHQcd+VEeHnmkhYrlAA8NE3tHxTeGZ19lve9
	G+PV3ant5i3TtHHTo3kGhoXLhOym1+/kMp3DX/7oo88dZBDrwExQ6d84
X-Gm-Gg: AZFdTZfRX2e0ycgVxD/CRWVVSJ1rTOUKcMjxSukjXQAaK6ZV+SfFYSk4QYXoxFIMV3q
	pcfJ/35fuDhDuNr1DBkTPEXFlWqmd1D7MILvle74b4DRsxQr9E2zXQVSCPJ8iKD8TFxQB1CRsX+
	xz1LLaIVYGOccvSUQR4xSR45cIk4QgLchr1Jk3Oh6W02h9Gm8YV8HpL3f+J9GwJsugDDZ5RRlbr
	Xo2a3yNkfNHhHOpbeFO6svwboX3mIlOgux9Ha07/RNb+Mqbcv72bSlZgXxaaEG+NY4jMI55Ca5w
	ZITx9MTsQa4RxWv1ZAmSlRk2peJksHZmGyUdNnGFhAD2aWSxV6VZk2kcfcaTciMAUdQNEB4/7UF
	mrvjZDIYwnjrA6caDYJGB20tYqZyhszgZmS/btqN3WtyU1wD56fvdkS2s19nzAVQmaEwPHYt7hr
	BAW45i7sSis8dlrCD3y1qt8ZN9QSDOVXOfYBfGePxVP39DJ6hwM0GEjj1VknoFnrpocqX/5JjRN
	hcftM+j87HBG60n7T+d6m3aI7Mmww50LGt1rxLfjpfJZV+3wbXFwDaSVot4OMrdKJRE/IqtM6Pq
	yApeioBrYA7ED+0eKcxZKcrNIojcXbUd1A1pt+Fx48/6bJG1mhRq6slXVIJBnaD4Nm4=
X-Received: by 2002:a05:6830:4127:b0:866:fc1:58ae with SMTP id 46e09a7af769-866304aa5dfmr2407678a34.12.1797537472066;
        Thu, 17 Dec 2026 11:57:52 -0800 (PST)
Received: from ?IPV6:2600:8804:5716:d800::591a? ([2600:8804:5716:d800::591a])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d896esm9555012a34.1.2026.12.17.11.57.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 11:57:51 -0800 (PST)
Message-ID: <b7f82a7b-d37a-476a-a822-e520f4aff31c@gmail.com>
Date: Thu, 17 Dec 2026 13:57:49 -0600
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
Content-Language: en-US
From: Ryan Brue <ryanbrue.dev@gmail.com>
In-Reply-To: <20261217180611.1137866-1-rathodpriyank@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Priyank, thanks for looking.

On 12/17/26 12:06 PM, Priyank Rathod wrote:
> Instead of scheduling data->work and downgrading the spurious-interrupt
> pci_info() globally, clearing PCI_EXP_RTSTA_PME synchronously in
> pcie_pme_runtime_resume() under data->lock (with spin_lock_irq) might
> be cleaner.
>
> pci_pm_default_resume() has already cleared the port's PMCSR.PME_Status
> and pci_pm_bridge_power_up_actions() has already resumed subordinate, so
> pcie_pme_handle_request() ends up walking an active bus for nothing and
> still shouldn't clear port->pme_poll when no IRQ fired. Clearing
> RTSTA_PME directly avoids the pcie_pme_suspend()/D3cold races, keeps
> pme_poll intact, and lets hardware raise any PME Pending event via a
> normal IRQ.
>
> Thanks,
> Priyank


That's a lot simpler, and after testing that approach it indeed works on 
my 16APH8 :) I will change v2 to use that approach.

I did have to clear it in a small bounded loop, because the pending PME 
doesn't raise an interrupt here. If Root Status is 00030009 on resume, 
clearing it once gives 00010009, the port's interrupt count doesn't 
change, and the port keeps waking up. Clearing it again fixes that.


One question though: pci_pm_bridge_power_up_actions() only runs when 
resuming from D3cold. From D3hot, could this lose a PME that the port 
reports on behalf of a conventional PCI device? If that matters, would 
you limit this to D3cold if it were you?

Best regards,

Ryan Brue

