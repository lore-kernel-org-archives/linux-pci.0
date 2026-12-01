Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796120960;
	b=0F9pRvj4HAnBlu9k7raOgZ318aygc/o2InhLZ/Cl1CAYElXU4CX+MUVREUJ/d5GbVMY7
	 icP0kCKA+Lde0i7YRdM4nZu+tFgTnzrTMLQXNgTXMEDqcenDsACE8oIWdqewtFiNmRSaD
	 Cg2eO79c/k4+xxuT74ecwhOhFpRb29oTTepppyh1fPdJAIZc0j8rgdLYSsfxwRv/gkDCR
	 LG7nkf323UEHldYK7z9Gbr65x6u549yLyV6P/LYKCvjZbZOmjUAIX6LGaPnUZbV5KrJWa
	 zIsZ6391tv7xrOu17ETZUEyksTNU/cirld3szmlt8uSUrI3vNgT16NEI5lYCIXJViSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796120960;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=taIqHeJHjC2B3QTdCEDH3fM48eFodqtAWZBqv/xmAAQ=;
	b=oFNZ/3c5lKtjff68/m24gO1dS+qkMl8poiSryEmZp+V/u8BVwXk/N8tr6lfToYfZv3lj
	 ibMXrUbD1V4HSBeGHXkn/Mi9YOP8jSnWGYNS+JmMpvnlzjSTsCa9DDGSnMi6CJOdoniEc
	 dMuY/CxWNZ3JnHwJtKUgAYDAJcfSTmF6p+yHf7phi3EyQ1dzNSOKYPcW9385TGISFfVrd
	 sREgcrTQTcykxW+v950puPWAvGIzhxpZSEbT6xmCLsLiA8KWjkWn6UPC0n9EN51yk13O/
	 uujVW2rVGBPBngp+LmeAib2bX843blRNf5Q0i2jVC8ac5Fala9JfZm2zBiOjbJ9+izw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Eu9mI2vS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e8E8kfaO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 552D9606A320
	for <linux-pci@vger.kernel.org>; Tue,  1 Dec 2026 10:29:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 552D9606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Eu9mI2vS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e8E8kfaO
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQ7uM1722698
	for <linux-pci@vger.kernel.org>; Tue, 1 Dec 2026 10:29:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=taIqHeJHjC2B3QTdCEDH3fM4
	8eFodqtAWZBqv/xmAAQ=; b=Eu9mI2vSksTsFkLA4p56wkbvuCB2WU2M+M/bjNUj
	8cRiNeVLQLG4pvPhjyo6Z/OSHYRNtRXCAVfPuvIWkdd5S8hDvURbPZ157BfkHmJB
	XzGMYkRQ7oLj8jJr6Ow8Qn9bg6DAAntwz3lUQ4yuLyoFYXktykfaBfRhMerWqgwU
	8ixWS1k+RX2O6qy/b0PSXIZz3J15ssYQgq0oPPkwaJUcONlkDJFFDG721Dgr9uI5
	hGNhmduQlfx1zOtJHuKWS4Gf1z1Bo7bY7w7t8vnjlgKuw1U8b6q7IDIftdrtoYW0
	4t1Rj1wb4bpXi5ezFYlqM1Rwig6PG3hhuFU1G3H0friGRA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadgwye-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Tue, 01 Dec 2026 10:29:19 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386a0f79047so12834254eec.1
        for <linux-pci@vger.kernel.org>; Tue, 01 Dec 2026 02:29:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796120959; x=1796725759; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=taIqHeJHjC2B3QTdCEDH3fM48eFodqtAWZBqv/xmAAQ=;
        b=e8E8kfaO3Cg+MuhMOEaquRh4q107iG7Yiq7fQBjNWBq/pkUFfZX2xPxaRcqsgfcMZ3
         zsbAv6hA+eOmWA/lEmEOcBoaW3wnoSENOCsokc/pa0hZPZYyF+MIgBg/20FLVDYrjnaE
         ZmokU4A+uSWtO6RpvfpWXPJot7JsExytRekHSc7hJIhxPpfB/thhgfBCym+zkl36IXJi
         nkysQxc49/6mh1npfhUHIJpaMMYn85nLSHpBrx4K/KpoV8sFaxguAnE18b+mJH3lrHbW
         A3U8KYxlOso4+WmZqVQa7BZPE1tB43L/OYIKMbFRrXAF17mar5JVfQqiIGSiImphwOso
         Gl0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796120959; x=1796725759;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=taIqHeJHjC2B3QTdCEDH3fM48eFodqtAWZBqv/xmAAQ=;
        b=oCh7DaYXYJXc7dkFEG3gsMZ13tbfU6VHS2clkb39EEKjM3SWnAz3zYC4LL3oU08X2F
         kjC4JMgU9wh9TJa/ub+on7KrfAud2lPjZe0z2CmdcKByP2DOr1zdSxM8cOaIsQRylYk8
         wBjFJA68HSvNhyG9kkCfgw8E+Pb/DFtmeeTAGNMJn/C8yWmUlp5RK98zro5OjAeHpfGO
         LzfIi0p3ejwqkeNKwvwmu8umWa/5nrW1uiJ6dcHncau4TwIGKIJ0PqvPBTtJcHTkc9v0
         r5aI1PULEhrg2xGoWgwGCNN/5euM+oc6RwAaYVl5pyU0RA5nhcuo/hr7cbDpNfnoOW3o
         qzag==
X-Forwarded-Encrypted: i=1; AL+hErEJDIPtsI1K7wirBWLR3u/sKp1KsSCirsMZUds6M8ZDvGhiNxVeTBsj2B/PH9SChoJxQ+NcqH1gJCA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9jgM+VOTuw5LUQ583wwMOs5lmaYhjrZPxF53tVlWRd44YJhxLt
	tNaooorLdeQwVnkadvirl6H3xc3GC+wkgZtMXrmjJ1CNA1jR4e0C1gDHClRm1gPzZx9/EkblKLd
	wKXJ2WKcF8rvPsQTUsdvAA62kLBw8a/66dHI2LPiGIxz+1OqghNjGS/fCC0g9jvU=
X-Gm-Gg: AZFdTZcyHLA6lW+T58FO24ZApDYDEI7P2nt9OtwVrkPZEMFIXRAvA9lmdPz7f3aYLaF
	rgRM8LhLDHkO4Suz8sVEcuyWm3qrl1Vral9bdXAJZoXYyiQuUrJiHeas4dI5GAxSxPn8KU2hlpQ
	mQ3FOtEGKIdHORhoZfbA7xrfaTOgqDnH4in2QuOdRrNlf9GHUk7ACHoS6pURiUJh0DHvDYvjh2R
	T0qgeiA2frW/adPUG/HiQ1F96B+LBEsDbu+hBTnRJ/bGhBLHuy5oR1CXF2mSW1sL+BJR489+2Uw
	rJRFIingkVRpFGy82Vpfd83YbY+jd1liXj8BN7Xf292Zc899pka/jFdK1HBFpxdT2IMGRF48WTJ
	YVMUSINpi92DcINjvrJ/Le5NQtULcGFB7F4AIpXpgWkbt1hrUkHYZDCiK01YqqbcuZXYOFuCjh3
	eUF8i42xK3mCDHrPmSzg==
X-Received: by 2002:a05:7300:f68e:b0:36d:4560:dd38 with SMTP id 5a478bee46e88-38571807cecmr33020691eec.37.1796120958710;
        Tue, 01 Dec 2026 02:29:18 -0800 (PST)
X-Received: by 2002:a05:7300:f68e:b0:36d:4560:dd38 with SMTP id 5a478bee46e88-38571807cecmr33020677eec.37.1796120958224;
        Tue, 01 Dec 2026 02:29:18 -0800 (PST)
Received: from hu-qianyu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e7fc3sm95925688eec.8.2026.12.01.02.29.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 02:29:17 -0800 (PST)
Date: Tue, 1 Dec 2026 02:29:15 -0800
From: Qiang Yu <qiang.yu@oss.qualcomm.com>
To: Lukas Wunner <lukas@wunner.de>
Cc: Will Deacon <will@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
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
Message-ID: <aw6he+/Vplrh036p@hu-qianyu-lv.qualcomm.com>
References: <20261126-fix_deadlock_1126-v2-1-c0ed50bc7b04@oss.qualcomm.com>
 <awyT2eWWL12bLxcH@wunner.de>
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
In-Reply-To: <awyT2eWWL12bLxcH@wunner.de>
X-Proofpoint-GUID: 5ueUr8GmzC7EfzG3_K6etf2g8kb3CsDA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0MSBTYWx0ZWRfX1O+0xZ3lx6S4
 n9e5gl+nw7OPyjPeoOBdxdpKqbRbwiYnDMmlL3XOfpUIvG/iPaWSnINnZdT6TgdBlj+fEg8o8NO
 m1/eVpAsJIQGLw5Mny8/L0zic3yMooPe7oF7NsHO+B28Ydm7zRzSS3Ni6jVeBOgXUom1VLrlMEN
 uDMtYpECTUFxsocRYNioSie6jQ+nhvxwgV0U1aZPvuCh0nIIrCbpO2Zfe2ZoU8U19vK2/1/qNPU
 ZwXKL+svGuP6OCg0YbfDlRK6jg3xF3myDJj969DJddSvAjnWorGTChQmyyajhVDs60o5SdWVfC8
 QOzGXWqgt714z497VeVBRvtmyyTzGenoxafsGXgWqV1ljxubnixlpfanoy20mpnHu38o9ctOLJO
 kfVM1zL6w6m3NLJxnyUyGo8D2tn6pkHPjendAfcdwEzl2wzM6n3OuvPJnH7mSLkp/Ga796AEbjc
 dJ8OPKf+nQJQBX/aLog==
X-Proofpoint-ORIG-GUID: 5ueUr8GmzC7EfzG3_K6etf2g8kb3CsDA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0MSBTYWx0ZWRfX8yhkfXdzP2Ei
 +QzRmGqSZDt3S9gwk8rIs9HKH+Wa/eaNzvDgdVQi0U0kD1qdHZR6Qg0vpoKkvhxec55Aa3k7bbO
 9W0I3JwPWRxEtCmHajnTtcPhu7w9FcI=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0ea17f cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=LjTsM69vYG4bKIzwk6QA:9 a=CjuIK1q_8ugA:10 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010041

On Sun, Nov 29, 2026 at 10:06:33PM +0100, Lukas Wunner wrote:
> On Thu, Nov 26, 2026 at 12:26:45AM -0800, Qiang Yu wrote:
> > Commit 5b3f7b7d062b ("PCI: pciehp: Avoid slot access during reset")
> > introduced ctrl->reset_lock to serialize a Secondary Bus Reset (SBR)
> > with the pciehp code paths that read the Link Active and Presence
> > Detect bits, both of which flap during an SBR.
> > 
> > pciehp_ist() holds reset_lock across the whole event handling,
> > including enumerating or de-enumerating the hotplugged devices. That
> > nests two PCI core locks inside reset_lock, each taken in the opposite
> > order by a concurrent SBR, causing two AB-BA deadlocks.
> 
> It looks like you're trying to fix two separate deadlocks in a single
> patch.  Can this be split in two patches?
>

Both deadlocks are fixed by the same hunk: in pciehp_configure_device()
and pciehp_unconfigure_device(), the up_read() / down_read_nested() pair
is moved so that it wraps the whole pci_lock_rescan_remove() section.
reset_lock then no longer nests pci_rescan_remove_lock or
pci_slot_mutex, which breaks both AB-BA chains at once.

What that hunk gives up is the serialization between a bridge reset and
bus scanning, which reset_lock used to provide.  The pci.c changes add
it back via pci_rescan_remove_lock, so they belong with the same hunk --
hence one patch.

> > A Root Port reset from link-down recovery takes them the other way
> > round, pci_rescan_remove_lock -> reset_lock (the boot path, via
> > pci_host_probe(), takes the same reverse order):
> > 
> >   qcom_pcie_global_irq_thread()
> >     pci_host_handle_link_down()
> >       pci_host_reset_root_port()
> >         pci_lock_rescan_remove()               # pci_rescan_remove_lock
> >         pci_bus_error_reset()
> >           pci_reset_bridge()
> >             pci_slot_reset()
> >               pci_reset_hotplug_slot()
> >                 pciehp_reset_slot()            # down_write(reset_lock)
> 
> Why is it necessary to lock rescan/remove for a reset?
> This looks wrong.  I suggest removing pci_lock_rescan_remove()
> from pci_host_reset_root_port().
>

It's needed because on qcom the reset goes through host->reset_root_port()
-> qcom_pcie_reset_root_port() which powers down the PHY, disables clocks
and regulators before re-training. So a concurrent bus scan would access
config space and lead to NOC error in that window.

- Qiang Yu
