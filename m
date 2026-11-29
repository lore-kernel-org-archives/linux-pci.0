Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795938898;
	b=cQNUVI5CLWUWoTJ5BUu9yV9MVgT00+7a9PfmBTx+Do6B3ptyLkwA/kUrE4+FeEE9orA8
	 4fokyw+rz6+MA09iijBpWu6HjCSBmD58uXv03DZjYnpG/NY4kwmtiqHe5rPUKT0tUTBOf
	 +bAAttVrZf6LWMWtHRBGAJwT54yyn/4oAhBdQVT9Dm1DSWfjn17pEL/cTupdRfEisgj8q
	 Tb3bRhxAewcPcNTYmDPAoa4wOlvQPBS/qypyyUnn/e+5Gr/ZqgRVD3Y6WepOUi4ZTlB9/
	 PCIRSiaUdOrdDJz/KJTPO3zgSvvF7kqXleUwJeI/BULSYR0wdZSaioZw9C+OWplfUfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795938898;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=LWm+doUV2UeOY4YvTe5MzyPfJD2xDR+ctprJ0mghE50=;
	b=anwqoJ1oo/y4kvPjvREhryzHO4ZEkmLDeOd2L20m1oLaBns2jYykeHyLTxXqCCfL20g/
	 DcIvh0ZlNguUFU5+irl9QOCUX6iFDX43YMeexTIhy1OMI/KzqQLm37wwxEahHGLgXmOkJ
	 7al2x23w/lcndxDcP1arOXcLOIWbw/VAKWiNIsXlIpID5o1fa55d2TMoPh0aZ3WxM7Unl
	 ENiW99UuVRFIJStwQksQlS/P2aAng/g78wjSzB/aS4W1H6r+QMnI0eYbEBwMldoWrrmEe
	 3IHF4h4tYTCrDCOWJrJidJbSrKEE0DiBWWYT9XMXzk6oL7ervSdd/sROm3Kw2WbabQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Vogbu3jo;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16A7E606A31C;
	Sun, 29 Nov 2026 07:54:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16A7E606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Vogbu3jo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=LWm+doUV2UeOY4YvTe5MzyPfJD2xDR+ctprJ0mghE50=;
	b=Vogbu3joLBC1+m5OhWog8jTvTzJgC/mUu69WnLPde/hV93sHhwDwewuDQsuQnp
	yvPsQWHIrbLwFRzJpumbE7I+srWxCEuQP70HaHqMM74sbbh+s8bKomACgQmLKcnQ
	R9qVLuA+W7i/YWWIULABIo2pyr+FYOfKE49Z4c5yTIPGg=
Message-ID: <0c1caf3d-27b4-4d0b-b310-53747b0c07fd@163.com>
Date: Sun, 29 Nov 2026 15:54:00 +0800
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
Subject: Re: [RFC] PCIe host controller async probe vs PHY request_module
 deadlock
To: Andrew Lunn <andrew@lunn.ch>
Cc: hkallweit1@gmail.com, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, bhelgaas@google.com, mani@kernel.org,
 linux@armlinux.org.uk, netdev@vger.kernel.org, linux-pci@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261127074329.747914-1-18255117159@163.com>
 <00ca72a9-ff50-4842-8aa9-d68416212e8b@163.com>
 <582bbeb8-13ec-4533-92d4-7216c20fb78f@lunn.ch>
 <c09512dc-b926-48b6-99eb-d7ba13cc276b@163.com>
 <2d798e7d-5e49-4a37-ab9b-a0d596d4d50c@lunn.ch>
Content-Language: en-US
From: Hans Zhang <18255117159@163.com>
In-Reply-To: <2d798e7d-5e49-4a37-ab9b-a0d596d4d50c@lunn.ch>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:QCgvCgBXcJ8Y2gtrCDsqIw--.41831S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7Jr43Zr1fGF45KryDWF4rXwb_yoWxCrgEkr
	47CFWrCr1DGr48KFWxGFyfAwnIkry8u3y5J34DtrW3KryUJry7KwsakryYgas5JFyfGFy3
	XF1Yvan0gr1DujkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IUUfWrtUUUUU==
X-CM-SenderInfo: rpryjkyvrrlimvzbiqqrwthudrp/xtbC7Bpa-WsL2honFAAA3C



On 11/29/26 00:28, Andrew Lunn wrote:
>> Hello Andrew,
>>
>>
>> Would you have time to review the previous discussion? Additionally, I will
>> continue to conduct tests based on your previous reply.
>>
>> https://lore.kernel.org/driver-core/DGZJBMG2Y738.2MU5LXVGEDD47@kernel.org/
> 
> That discussion seems to stop without coming to a conclusion. And i
> don't remember anybody coming to the phylib Maintainers to say there
> was a problem, ask for changes, etc.
> 
>      Andrew

Hello Andrew,

Let's return to the discussion at 
https://patchwork.kernel.org/project/netdevbpf/patch/20261124070753.25972-1-18255117159@163.com/.


Best regards,
Hans

