Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796286626;
	b=ST2pIS48GuaZ0B2tWrnvfe/IdNj5EaBx/QA7nQWayjiZOSYDw3nq2H55wHD0+xbe9+Q8
	 tejiusaVMP56pHtJ2haylqiTcu4hmH2cg0IUUjnDvPPcVrWKzgZunC5EvCErGPrOgoqXB
	 kirlvaLd8aSsRVfH5oiHi6nl9UBa41nLVUnkNRSAtUxxNN0hH1w2DrdgT88ruCN1N0RyL
	 c3lYiZ7630GTT/6SOuauiAJof+gPxyIT3V6zygSUFJ4AH98UqA89tbVNcRtJjhx/JcrK1
	 1zYhk5wwvvWTfxZsuhY3w4L4S4BtR23BuSRJmHtpkpP3Xt25pCnF316g+WrHTxtwLRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796286626;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JJXXc8RndugWJRVGlsITr+AYD6MpSJkID1Gbrhu3ZOU=;
	b=lZmM7+bccRsKo5oYb4PUTEa7FEzAeQEpsG/EqewV/7LAIyUcMiRKmoG3URYcnS61Q13S
	 D/iRJ84XBMsVB8eXU9Vs/pex32h4rD7faB9W2WXm+tCo+YBkUKEyOIw/nyGc5dxoiBqEe
	 dubac2DWtg13qucNjO/h7bFFZYDrEd5rjxlx8zWK+gSa5Ug7Oy4HelEnOHy0VewjfUg1/
	 44tR0ed0XeuzhYgo6rAPl0V4ekdA+ikaGdStOxnOFw/vCjmvEk2RU+/sX7id+/Cy+3E3+
	 m8tkYAIZgbuVtDtQVaUGb2uxuOiCVkX8yv6yjAO6U4OYhfmS1p8jATevQ+gl0M5ZUVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kDxzNLsW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=guaPRZ7g;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 761FD606A322
	for <linux-pci@vger.kernel.org>; Thu,  3 Dec 2026 08:30:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 761FD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kDxzNLsW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=guaPRZ7g
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36juih2837692
	for <linux-pci@vger.kernel.org>; Thu, 3 Dec 2026 08:30:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=JJXXc8RndugWJRVGlsITr+AY
	D6MpSJkID1Gbrhu3ZOU=; b=kDxzNLsWkD41P7DAMwICGREnAymq9c7UcIyPVSvv
	bRvCnPVQT3/5Z2npA5tkLkYkS4OfBMl/NC184f96d8lP7KY7C8dAJfYShFszSa43
	PV0/jhEWObBo28kUxe8JCGWPZQROXplCVx+UMwKCAn6xmPPNpJman9qX1zicgOb6
	1AxQtBPaYloiMsk3mpd3qWRhCiiGmFc4vsYJ/ldc+ZVYDvLSV8dQ0yLnlubxm/Ll
	6PyqIdZ1bkQXhptSdcwW+fGJdSoKZXI6y3YSfwepkM8wXl0GChhVuMEnga3E8j+V
	5ghum5OGnO4DdwN0EKHfCR4ztO6HzprOiWD0hqsAsdrD7A==
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb1y78t9c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Thu, 03 Dec 2026 08:30:24 +0000 (GMT)
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4b37620eb73so18099436b6e.1
        for <linux-pci@vger.kernel.org>; Thu, 03 Dec 2026 00:30:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796286623; x=1796891423; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JJXXc8RndugWJRVGlsITr+AYD6MpSJkID1Gbrhu3ZOU=;
        b=guaPRZ7giSXx90neAa1/IKKGCGuPYsZriu3WxIevWdcbuj6tdg2sAIqXLJVK3QFEOp
         8x4JuaoA+0BAPG6NoK8veKs3CZoGNKGYiNQqhU4kR7JJ46vBMz58KxY+dhQoOEE1TtVK
         TDwkXTQlPZgt5KO16drdqjt29nBuERfBS3130DTR6f8WXSEphS68FRlI32kzAwJinP1c
         xKdKHoODNLxKR/faND42ezkwWlCKbjQ7lGruqv1TuG5P9T0yO0p2vRo4+8A1wHidWxhX
         Avi1Qzw7unzxtTIxr8J6V6Qx6etCwVXwW4omEmCugCVFlyPlWsYO+y8QV8FVQzzeED2w
         MbhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796286623; x=1796891423;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JJXXc8RndugWJRVGlsITr+AYD6MpSJkID1Gbrhu3ZOU=;
        b=Y8Ajllv3TjGJgW1rEYH8G8zyBtu0fCA7bw3WZziip9hzr/N4z7GINkzxTaUR5rI2Oq
         0NL6NOMXP+arCrS8qS9KPFoZADBlFqVT5r4b7n/88MorRPVQd7OfOKs+CPcaezYfNJZw
         F00Se2mKAPrgjVcw6yJQMdEgziHzIaGWv/wxKOVG5pl5Fb0RMmPyJXS+/Q4jpuqRdEix
         jdeihva+z/GE99GQ9OlCIlatYJ/ayAk7pskLN+0h+pch8vrdgJSDpCqp015pARhGsLT+
         hywG71azsJk1V1qiebLtOgg1Ym6otwl7oB3QqZ4jQZOW10SXK6FZyVloLOnUGYl9XG5D
         touw==
X-Forwarded-Encrypted: i=1; AL+hErFxQTSgecOBfhNLFZWf/DzHLJVvgALInG3cziW9UfBJXUapwEe8R1njt/Jl1abcWIKnGCq9B0D46B8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/y7RmST/fmE55lHHuRSq5y9r559a8EhlD5mHKjLg2Dakw1nwzs
	PIOXGshrsACjOy96fRF/0l+SofcNo9W8opfF7dG5wEjgOGrvOItVlbpgjND3+OCQXYGoCs05teH
	l8FkJ4bpwcJOPJkOSFZOdH5dVJb2gPLXEXKJi1FpOcVXyIA//NMcrFJjZZblLC7U=
X-Gm-Gg: AZFdTZdT77/X49GQUkDnkgwt79OM5zPR+eEOx65wPdBDNrWqJ+kBKkdz5d9C9vTlUQ2
	Frl5URhUQnPYmQeNzmfEVP+wAZnXHrjcNraPQ4ApFAmDMYOehC64Wtb73XYyEs5kWC1NPiEV6HB
	66Dt5iQDAFbqwpTN/xbTVP6lqavyVXiM22wpezM4IfrCa35ilOjw3LIm7qwZt06mXgjcqdAXCqs
	UaEbBMSpI2H9Pr4RUXRgJ1dUmFqVqINsec8ZsSsasxgDI3XyRYbDqTP3KRQwXxPABjuI7hADVdD
	TXlqSeitxyop4q2mShmtBpekirNBc7oRMz/O2aO3W++9UtkRRPGjKzgTpu2YaLEbZqJ9Rp6yA23
	LL2uZSDFRyZTwr47l9lbc6rVKDK98eCXsbvwYJDUjgVSH9V8r9jjFUc/vuJDDQJyOkyyoLRsFA6
	CAgNS/s4cX6Pg+NU/TkT4=
X-Received: by 2002:a05:6808:13d5:b0:572:dc48:b773 with SMTP id 5614622812f47-57a06b1d9bamr47247285b6e.1.1796286623562;
        Thu, 03 Dec 2026 00:30:23 -0800 (PST)
X-Received: by 2002:a05:6808:13d5:b0:572:dc48:b773 with SMTP id 5614622812f47-57a06b1d9bamr47247256b6e.1.1796286623098;
        Thu, 03 Dec 2026 00:30:23 -0800 (PST)
Received: from hu-qianyu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5ebdc0bbsm36179858fac.6.2026.12.03.00.30.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:30:22 -0800 (PST)
Date: Thu, 3 Dec 2026 00:30:19 -0800
From: Qiang Yu <qiang.yu@oss.qualcomm.com>
To: Lukas Wunner <lukas@wunner.de>
Cc: Will Deacon <will@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Krzysztof Wilczy??ski <kwilczynski@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Nirmal Patel <nirmal.patel@linux.intel.com>,
        Jonathan Derrick <jonathan.derrick@linux.dev>,
        Frank Li <Frank.Li@nxp.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
        linux-pci@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC v2] PCI: pciehp: Fix AB-BA deadlocks between
 reset_lock, pci_rescan_remove_lock and pci_slot_mutex
Message-ID: <axEomzqXTJyUjwQ0@hu-qianyu-lv.qualcomm.com>
References: <20261126-fix_deadlock_1126-v2-1-c0ed50bc7b04@oss.qualcomm.com>
 <awyT2eWWL12bLxcH@wunner.de>
 <aw6he+/Vplrh036p@hu-qianyu-lv.qualcomm.com>
 <aw6ugQV7LFWBq3cw@wunner.de>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aw6ugQV7LFWBq3cw@wunner.de>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzMyBTYWx0ZWRfX3LLVKLizQssU
 3z2nMl+j7bGp3uc3zPht01EHywBATxloB526guumU47QvIiwe40SXeXFUOYpxty7NI3hhPd1JD9
 687w8wzAE4zXaoJ/JAkd0zHgPWP/HtOhIvWmy1WERJa7j6x/HlMGwyZExiyD6mih6EPLZUQD7sJ
 4MHrwAumQLZAFZuB17VeLbc792G4cGI3KpldoQdEHzwlHCpDo1PCAhxB61d50mJLYTnQtmPO6Fz
 GoTu7wihiN5dRS1R+1CmdsQBk937eCGDYh/1HZHws/j0H6x8K78s57mo8Uty2PJmikNjCZuFOle
 BafHFWaQRSUOsV+JlUpSaiBAhHJP+JLJ69upa5H8MRsuMJDitZvOBad6wi5oVRaFJSNKiPh6v+p
 CoT3kcfg1+iS0cDYR4gPIZDjHf8skPKyMCeG2WHlbrqww0NEKnpFra3gQpZIRN3lAKlF3jMHsbB
 PTFwZ4LB5RIAwS2ZSLw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzMyBTYWx0ZWRfX7pvtpp69uKmo
 PxUtY9/uzyxV9pc6YeK07wnYUhnKEHuzVWqojyajU7Shy/07WMlWaOpOTyuO1HiIGScCeGtydkl
 xY7YbWj8wteUmSV1RUG1r1uWC11GhV8=
X-Proofpoint-ORIG-GUID: q7F0EPBSCSh1e4egRTaWOxOvUOkxbfDO
X-Proofpoint-GUID: q7F0EPBSCSh1e4egRTaWOxOvUOkxbfDO
X-Authority-Analysis: v=2.4 cv=a+elZkSF c=1 sm=1 tr=0 ts=6b1128a0 cx=c_pps
 a=4ztaESFFfuz8Af0l9swBwA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=CfMk25AW4iCBKnjFhjIA:9 a=CjuIK1q_8ugA:10 a=TPnrazJqx2CeVZ-ItzZ-:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 suspectscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030033

On Tue, Dec 01, 2026 at 12:24:49PM +0100, Lukas Wunner wrote:
> On Tue, Dec 01, 2026 at 02:29:15AM -0800, Qiang Yu wrote:
> > On Sun, Nov 29, 2026 at 10:06:33PM +0100, Lukas Wunner wrote:
> > > On Thu, Nov 26, 2026 at 12:26:45AM -0800, Qiang Yu wrote:
> > > > A Root Port reset from link-down recovery takes them the other way
> > > > round, pci_rescan_remove_lock -> reset_lock (the boot path, via
> > > > pci_host_probe(), takes the same reverse order):
> > > > 
> > > >   qcom_pcie_global_irq_thread()
> > > >     pci_host_handle_link_down()
> > > >       pci_host_reset_root_port()
> > > >         pci_lock_rescan_remove()               # pci_rescan_remove_lock
> > > >         pci_bus_error_reset()
> > > >           pci_reset_bridge()
> > > >             pci_slot_reset()
> > > >               pci_reset_hotplug_slot()
> > > >                 pciehp_reset_slot()            # down_write(reset_lock)
> > > 
> > > Why is it necessary to lock rescan/remove for a reset?
> > > This looks wrong.  I suggest removing pci_lock_rescan_remove()
> > > from pci_host_reset_root_port().
> > 
> > It's needed because on qcom the reset goes through host->reset_root_port()
> > -> qcom_pcie_reset_root_port() which powers down the PHY, disables clocks
> > and regulators before re-training. So a concurrent bus scan would access
> > config space and lead to NOC error in that window.
> 
> Doesn't that apply to *any* access to the devices during reset?
> Why prevent a bus scan specifically?
>
It does apply to any access, and I'm not claiming a bus scan is special.
The point is that the other accesses are already accounted for and a bus
scan isn't.

For AER and link-down recovery, drivers are asked to quiesce MMIO via the
error_detected callback before the reset. After a hotplug removal, pciehp
marks the devices disconnected and config space access is short-circuited
in pci_{read,write}_config_*().

We obviously can't defend against arbitrary accesses -- userspace poking
config space or an MMIO mapping directly, say.  But every legitimate
in-kernel access during a reset should be covered one way or another, and
a bus scan currently isn't.  If there are others, I'd say they want fixing
too.

> If this is Qualcomm-specific, why is it in a generic helper?
>
The race isn't qcom-specific, the severity is.  qcom's .reset_root_port()
is just an alternative way of resetting the link and is reached from the
generic pcibios_reset_secondary_bus(). A plain SBR racing a bus scan
leaves the device mis-enumerated; the same race on qcom takes the
controller's clocks and regulators away mid-scan.

> If the Root Port is hotplug-capable, pciehp is prevented from
> de-enumeration and re-enumeration by the mechanism introduced by
> 2af781a9edc4, so why acquire an extra lock to prevent the same thing?
>

I don't think it prevents the same thing.  2af781a9edc4 filters the
spurious hotplug events that an SBR causes, it doesn't stop an SBR from
happening in the middle of pci_scan_slot() or pci_bus_add_devices().

What stops the SBR there is pciehp_reset_slot() blocking on
down_write(reset_lock) -- which is what 5b3f7b7d062b introduced reset_lock
for.

> I assume the NOC error causes an NMI?  Shouldn't the NMI handler catch
> that and handle it gracefully?
>
This NOC error always ends in a crash.

- Qiang Yu
