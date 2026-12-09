Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.207.22.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831194;
	b=wZ1JcxxmA1d2IgiCIXnrFDCTTg+OxHZsNJV7xJFwjizeV1KTBPLh40zED2xiK/ALfYPO
	 9BPnszddYmeD8ZdsHw1+h2IJQUC2hZK7BE2TuZBLlibF6ej6okwhSU6XOkosnwrVZv3rB
	 hJSCCEL7WjqUFtX9lhGeJTqHDjHrFivasESe/Vs/d0uVtCzvJYdVrX9WZwgjdIkXAbZA/
	 8kMr4HQL38EuPToYgB+UnTaDvaRlBc63bawOFontHk3QlK1Q+ODtj8sCOrOLw35y8E11D
	 wcM4YXNvTxqRoMEzc34gHzTcLc1h2EPsXRQN4Irf6lKZ9NXPmKbxn/HZCD4uSO8xX3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831194;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:Message-ID:Date:MIME-Version:User-Agent:
	 Reply-To:Subject:To:Cc:References:From:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=AKF3FlsqMSDU4QE6R7gZbrpuV37kyR7uHLj8GS8bgGY=;
	b=TIdObQV7Y0s/NMOJG4s0aozeLPbCBy/uf3tbuGMNIT1AG9wT+rqNAxzmyzDJGvSH8jwf
	 pID/4hg88JJFR/wOP7/FWpD6PPaLFtF9Zlvp/skNlr1cafbx3IW4hS4yEaSU2GH8O9NJW
	 upvTKdhgxJ8atFacAvuVobnKv1lkq1qzfBc9/yo7mH9KXQJblGD2AESj05s3pjdSOpak/
	 zmn/HdN4veMwySpldbpg8Vpgbe7Vlq+lIr7OjqogT24N5lPoH3qLjTaG6iBVaa4hIOrR3
	 dFyxp7kHN7Ly35+M2ye9yNEms9/3lFIcbTdYB5+5TKALWk3telL1Pw9jHWfW3Kjcixw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=54.207.22.56
Received: from smtpbgbr2.qq.com (smtpbgbr2.qq.com [54.207.22.56])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A589606A339;
	Wed,  9 Dec 2026 15:46:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A589606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: esmtpsz20t1796831129tdcd83d94
X-QQ-Originating-IP: p0gcrDAaY0iGjeA806n2arebft2tITaC3S9rBth44sM=
Received: from [127.0.0.1] ( [180.159.160.209])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 09 Dec 2026 23:45:26 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 4688835900397284230
Message-ID: <065E07ECC0CCDED5+d5de9df7-e6e3-43fa-9db4-aade09096e22@radxa.com>
Date: Wed, 9 Dec 2026 23:45:26 +0800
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
Reply-To: sophon@radxa.com
Subject: Re: [PATCH] PCI: Avoid bridge D3 on Qualcomm SC8280XP
To: Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
 Alex Robinson <alex@ironrobin.net>, Bjorn Helgaas <bhelgaas@google.com>,
 linux-pci@vger.kernel.org
Cc: Steev Klimaszewski <threeway@gmail.com>,
 Manivannan Sadhasivam <mani@kernel.org>, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261208213516.3216-1-alex@ironrobin.net>
 <20261208213516.3216-2-alex@ironrobin.net>
 <4CC29CA25B115432+4dffed77-f546-45e1-b801-ec44dd1ceb27@radxa.com>
 <2b5f95dc-2a58-416e-9e8f-492f36699cd6@oldschoolsolutions.biz>
From: Xilin Wu <sophon@radxa.com>
Organization: Radxa Computer (Shenzhen) Co., Ltd
In-Reply-To: <2b5f95dc-2a58-416e-9e8f-492f36699cd6@oldschoolsolutions.biz>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpsz:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: OHSUP3LVL1ezQ1onIrrxTb//K6oynr2iauhZSghQfZREBJaCPJzO78Wg
	kRVlb++zWBJf58dc7zXFdII3SCoG4EV4LNXaab10UEMS5Un1WsNuBNP5foyKHoNCTpAS/yk
	WXklpf5FS1IoTy+DJa4LpbYqIoAIsazP0mOaP7fnNjO7oZ9D0VzHNmOiQMMVWIefBYXyB5h
	acozzDqsHDF9EOIeJxWxo0Iv/AXiBIJwLz5prh23cZYr1fcdSb+i57lF2Q5VKidaVc1lj9S
	EztnlUCmG202vAHr/nP6p27/dZ8/MTcHt/k15ZuKefPnZoO86AC9NH3qKSIXcNIR5+JNcKa
	HsyaIo9hQ7Eq++GmgSfqK9aUqS//xykasTezQuGi19TmGHBs94kpKx5TXb1pbJUArkuAXqg
	wrg/nvbPm1vCXtPWuqTbg1j9WMgt9UbDY0anAQBBSwMACuiw1+sBYma+zso+gxM6iaaCoyp
	Bm/Wsd1vfX4i9dJOYS69K1Jv/nuqM8fNFpGJ8AVV6jiRyY/arysTAqZ3/SytZX3S+gKeLsv
	osf5Gi8nIeXv/tkUZKe5b8L6A6vA2Ez4SqK9wR5BNm75DIPm5okcVr6BuNn60sdT8XOMPXr
	/UrbF339F0aqMZEQMqEkQfXsYP8iPj2LEinp9z/m88vmDztgaEPA63uwHhpBKDwTiz8REz/
	chxK9MlAw1uHNipskyzp+uKwg5CWXGj40ae+0yvP7ouH/W37bOU0l4FeZriu6XD6sTSDtyj
	EzExIfn5xzl6k76Niz5IlKyfhwPLBCINITIOlCYM/BH8TcZcmrM9ee5g6jkKgCi12Ie8ENG
	pNNmeZLAt62YHca+7DFVHf/drVQzcsZ970LYkLFRFc3DtB/wHn0S5uAaJGtVVgPLiUFtUC0
	WlNgctRefynvvwAuNyNeu9eHMKrZfOsmvHAsGGf63l34C3GIlkeBnv+rfTeAuJ5OKo26FAo
	Luoqt7ymyypoLJXi/DJ4HoBNELhl0H/GXuXPcJxWzYSz/TQ75ahGOIyMnseEyvNMfUFs1f7
	d9n0suwn4cZqwsD8tdJqU74yKHxu8nwRIPRLje4g==
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
X-QQ-RECHKSPAM: 0

On 12/9/2026 11:41 PM, Jens Glathe wrote:
> Hi!
> 
> On 12/9/26 16:32, Xilin Wu wrote:
>> On 12/9/2026 5:35 AM, Alex Robinson wrote:
>>> Since commit d4c79b63d82d ("PCI: Allow D3 for native hotplug-capable
>>> Root Ports on non-x86 platforms"), suspend entry crashes on Qualcomm
>>> SC8280XP systems when a Root Port enters D3.
>>>
>>> Keep PCI bridges in D0 on SC8280XP until the controller-specific issue
>>> is understood and fixed.
>>>
>>> Fixes: d4c79b63d82d ("PCI: Allow D3 for native hotplug-capable Root Ports on non-x86 platforms")
>>
>> Hi. Could you check if this patch fix the issue for you?
>>
>> https://lore.kernel.org/all/20261205-sc8280xp-icc-d3cold-v1-1-931b141891f5@radxa.com/
>>
> I did, and its not enough. Sending the root ports into D3 crashes the SoC on X13s at least.
> 

I took a quick look at your tree, and I think some patches are 
incorrect. Could you try my tree here with minimal addtional patches if 
possible?

https://github.com/strongtz/linux-radxa-qcom/commits/sleep/cxsd-7.3.6/

-- 
Best regards,
Xilin Wu <sophon@radxa.com>
