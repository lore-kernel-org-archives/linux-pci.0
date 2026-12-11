Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.254.200.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995237;
	b=4Le3Xan8wtqh0yV+B51e1dQ08RQIllQmXlSuMkiJi+n+8MrqF/Z+T9+7WCGaRHH12Tri
	 Hvs7vFMwaJ5F3HZ22tStlqqRvINpcS/w1PXJiTZJlOyKoSVZ3tVEJUgD3nnzXQrjHOc/C
	 aM65pjLHDG178VzZcHQWCVrEzooKxDgQs2AHym+z4VBdOzGld0/l/d+TyMFJCvqUlOST6
	 2FU9B71qGlAUJ08QvwMx6ECMEPPORvZ5Hk+OuRnyhoE1aD8lGnBIutNy6Owgt3IHbsvsk
	 wb8nZ2LwQcM3qW6S9SE8EB+JaEBVVF0XpuARP33F4Hbemwf9uTRPFEaqmlqVAVoC6Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995237;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:Message-ID:Date:MIME-Version:User-Agent:
	 Reply-To:Subject:To:Cc:References:From:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=BKQtKhDLYEYprX5CIO4rr8t/cSMTunTLIaIDLJhK8tk=;
	b=bCCt0ZoyujqUYgYLtYVWMrqZ7AJGSTHIDfAkT3Sz7zQPT1UnmZ8FiNCPvZJpTFn8yG0C
	 bzN91Ly0vA99bvKJB1lUZzsohHKO12XomjJsdnJvBrZWYzPNSJ/GkmFt6swxQxQ6687F2
	 zbuxv9aF1LdFYU09CBx5HZpsvxs3HB/mg3hPt8ejSEH55Lkj0tQ2eQtaARt6N7JajD3rm
	 9owvFBPuiawJfdtazmec67Hyp+K2/Nmm9E4jmYRXloeH42NBAIX1Izsm24Hd65xS720SH
	 OcowYHQtbTcfDKOsc0WqlZ7kG8Et+HYsb72TLp+u+dCimzH0BmHGAQ3Y8a6alqIfq2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=54.254.200.128
Received: from smtpbgsg2.qq.com (smtpbgsg2.qq.com [54.254.200.128])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5A42606A31A;
	Fri, 11 Dec 2026 13:20:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5A42606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: zesmtpgz1t1796995178t1f4f19d2
X-QQ-Originating-IP: rVN7jcz7847MdRJoRV6qOrQ0KltKxP17sGFXpvMaHYU=
Received: from [127.0.0.1] ( [180.159.160.209])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 11 Dec 2026 21:19:36 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 8593468524196282205
Message-ID: <06AD715873C87458+d3f31f99-4a6e-44c3-81ef-9dda3e523b97@radxa.com>
Date: Fri, 11 Dec 2026 21:19:35 +0800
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
 <065E07ECC0CCDED5+d5de9df7-e6e3-43fa-9db4-aade09096e22@radxa.com>
 <223af000-d87f-439a-8db6-4341a6e2b4a8@oldschoolsolutions.biz>
From: Xilin Wu <sophon@radxa.com>
Organization: Radxa Computer (Shenzhen) Co., Ltd
In-Reply-To: <223af000-d87f-439a-8db6-4341a6e2b4a8@oldschoolsolutions.biz>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: OHihwGGO5mNaFzd9MeiJqQNOrxJ6ZzqWJCkeZ4x0sEgzBJyv5Jb/DGUt
	DpcXC6recyk1foLMNyfPNKBwbwTh6JKV91xsEjK0vKHFRFUGwm3/PQysrRGBUXRxjJC80mi
	Sjmfpv2KS+4bhyAkgMCmoTq23XoKI/NHyZj17yS0zLw0sx8QVAdlX4p0JxeNhr1OS7AyGnA
	LrqRo0YwcUa6aMzrWFdKW65l1ah2trrBrCp/i/NoCPb/aJTZvPh+1Q7icueskoH696H815y
	7nAjZvayFhd4MCyfm3AJG0LYNI0/uzOsK9GvRMdpKZw7oK5BNwZKjXZA4bei/nsfPX3cxOJ
	mJ/fvTe6aqIGosV0mLHdesuK8/Mqcq5rU2+MER6ibURnlL0NBwR8IbiknFLnB0TvXyqU8PA
	xVniGPB8v0QQ/9PLpBdXqOReFLPqzhhR9GiGatP9SsODFPewmN3M1zv2udv+6E2o0hZT7iq
	n/aOAcidFsPdnzASaFdzIRthRub+aI62EzARFTUoRWssf1jXMNgdHnrj4tVWYMKmGjzx2MX
	a17apm2inVxPlE5Fig8tD0wcSVg4B5KMTK9DxCmtMyYDisa8KmmAK7RrECtBv2ZCJJ2MBMe
	cvkUvrsiGkn0yFq1S8D5aiJnlWnNXnrNT0O/8v6b9FXmxDG6Ydl5AJzaKw7z3YjgVDajKpu
	EoUYCQ9ev2gmKZDGtIeBOIVFBG/FrW9Y3TZ2NISJyZlYvaTM87krNyXKaObaZu2/LUR+0DE
	2EpwZ/ik8OYZBJ3xzsEIkefZ1697XlgC4k9Wm0vRyAdu9vYGEaE5jaOObcl1//S3TXdHSwn
	LSRjUR5xpFCVH8Su5DfhHTmv5tYJcdSc6M25Ui/7Z0cmnbMqGiLmPe348h675otj6gQ1sCi
	fMJHlRs/BoOkowsl4UGAdK6Hf030/T2MmCIdIY/NECysdQURL38FwoAjZiBW13czh2IO1N4
	4iI/vDptZ/KXJlUQ90hJJ4jKi1lxOh1C1lhwpqdUkgEmeXvqjlCl7146qYstLUQ0xdFpGuY
	+WLL5UXaB6xJZmm3Iu1P1qe1MakoGtFjqz5n9qXg==
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
X-QQ-RECHKSPAM: 0

On 12/11/2026 7:49 PM, Jens Glathe wrote:
> Hi Xilin,
> 
> On 12/9/26 16:45, Xilin Wu wrote:
>> I took a quick look at your tree, and I think some patches are 
>> incorrect. Could you try my tree here with minimal addtional patches 
>> if possible?
>>
>> https://github.com/strongtz/linux-radxa-qcom/commits/sleep/cxsd-7.3.6/
>>
> 
> thanks for looking into this. Since you're working from the
> documentation, I'd prefer your approach over a platform quirk.
> 
> I tested it on the ThinkPad X13s (7.3.8 base), with Clover's
> quirk reverted and these on top:
> 
>    PCI: host-common: Fix early bus-walk exit in d3cold_possible()
>    PCI: qcom: Skip ASPM enablement walk on resume
>    PCI: host-common: Ignore bridges when looking for wakeup devices
>    PCI: qcom: Resume the controllers asynchronously
>    interconnect: qcom: sc8280xp: Keep CN1 and PCI0 alive in the wake set
> 
> The Root Ports enter D3hot, all three hosts take the D3cold path
> in suspend_noirq, and the links retrain on resume. I also ran a
> 10 h s2idle test with the PCIe GDSCs allowed to power off
> (PWRSTS_OFF_ON) and saw no crash, abort, or reset (resume in
> ~2.5 s). So on the X13s, the bridge-D3 quirk isn't needed with
> this stack.
> 
> Two notes: 1c00000 still logs "Timeout waiting for L2 entry" on the
> way down (unrelated to the quirk), and the X13s still does not
> enter AOSD/CXSD yet even with the PCIe GDSCs powering off and all
> APPS sleep votes clean.

If you mean this patch [1], it breaks AOSD here by causing the board to 
reset every time it tries to resume. The power usage during suspend is 
exactly the same with or without that patch.

[1] 
https://lore.kernel.org/r/20261206-sc8280xp_gdsc_allow_poff-v1-1-4ffa9a8a9e7d@oldschoolsolutions.biz

-- 
Best regards,
Xilin Wu <sophon@radxa.com>
