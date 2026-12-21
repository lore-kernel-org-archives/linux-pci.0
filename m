Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797852653;
	b=Xa9P8boJ9TBHwhYPdSOJUJHj1UHfzaD0a8HfpNfh2rNDY6T4Z4QNcHU5b2bOIj6G45jf
	 KjDAw8NsPd2pJcLyvaPbhagHZV7u5Y43TFL1hu5nRATJRGvmywVTFGutLKwtVaEVdOJRP
	 FKQoAADXRlgouG3Ofpl4eH4SRYTKylfJwrmpE5q/R6c80YRiAqFC1T/mA/3KDq5p3J8tE
	 Es3bS1b6TpQN02KXvIevGJ9AY5vZzeXXqvPzhzPGvsbJmT+rq+RgiJuE7CzgsYH0ithnv
	 +ZHAYV2YnuRHDHeOGCfZ+vkVlM3JgqObLt7xMDg7NgvqzeBDsGDkB3tHA3s0mrUZGUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797852653;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=q3wvRMIyrVZsNMYjszHtKfmdYdpQ9ktFE4poucqs9+I=;
	b=yHoqmTzhccV5c3yV8OGwByuUXMNMS941epZOtTGqtkcMZMo/idHNx9vwhc8UhHw7xMdS
	 wE+5lfQIdly9042cpxQoszS3KXVtaSd8xca8Wf5Zz+BTfS4wFLFHKW8Eb9Rp+4+HFMXtb
	 uprFb9Ew44cgjiyVCBsMjJZoyotnOQZFZpCtGwLMbq13uJcg24PjdVY6ZasVP9FssYfH0
	 dbKlWC8pLDYgo9vNQ7Q44fbeYJttE5VyQzCDODp2osZEWAYhJWHHIsdkoF+7Gtj/T5O1J
	 znMkbaT76C24ZeodPynAMz3fwG5Au7fdqB52/xAtlwvKorlt5MaZjU90awDJ51ZwMpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pG5U6y8D;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GmNhZwgj;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23A13606A31A
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 11:30:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23A13606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pG5U6y8D;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GmNhZwgj
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL9ndSR1657069
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 11:30:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	q3wvRMIyrVZsNMYjszHtKfmdYdpQ9ktFE4poucqs9+I=; b=pG5U6y8DXilen9/U
	q43D81xJIUP+PtR6SMom95Va8zvZtOQCl4poMaopdzdZ2vXisf5Tx5pHMTbldy3s
	D0KQnxP5bxbHZ9yT3Tm8EatGWXWw958zwCUbrl3iO6d+yV7LLfrsDjBXnwherrNl
	gDriGEbca1lKpbAdMaMp/zk5aLACEp62xhQJtRM1ALaVMfyCtxgzgIkT+7+da/P/
	HFY0MP1X8viNma5XxasiTbdbGsw9UlSxavPaHWEMLB9bbEpYWUlMP85lCxH6OT//
	IdGBNhEHRCuZl9eqwJqg5+LrrMXziCjTH7ajau/rX54kViKQUK+/pbWIB/Qaa52S
	TzrvBw==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq16xgfsv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 11:30:46 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f53a47041bso33189655ad.2
        for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 03:30:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797852645; x=1798457445; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q3wvRMIyrVZsNMYjszHtKfmdYdpQ9ktFE4poucqs9+I=;
        b=GmNhZwgjEP/henNJEQj2ZMmQzz4dCWsCF7kdTxtYVorRZh5GtV1F6ieVz8UifJpfl9
         dbOkLBFmVE/3ABKQHvJErffG89T35yoJEGVQYXQOejso0MdEl948XjOZlrMpxhsQJdtN
         jPlCNmuQxFkeXWqYskCKUA5XzPbr5suQok/vHaUoaobi2C9fgAGsinavaR2ohTosZKp8
         kyPkNShrzfGrsWhhDxLY1eRTqCm6LmGCB939XF7xOG/OZngR45y2dvJe3tDuP0IsvEz3
         rheJviXIeYyIeJMeohEMLs8myJJ1FGdC+Y/qdRWAsEW533jMZ8x36YwyL3y4/R6hUJ2O
         BJ8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797852645; x=1798457445;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q3wvRMIyrVZsNMYjszHtKfmdYdpQ9ktFE4poucqs9+I=;
        b=MWL7GlzitNJUSM/vGV6F7c0KETOTzdzRSRI3TJfmLv1jt665N1rcZyYjUJcbzS7Jop
         wIjZy3JNVz5DUeZdFhZGmwnC/sCuI7BHFZ925+woFW0koYc8Vot9Pv75sUU6neXbDfZ/
         dLAas7yKnqXJOroHSbSh9MMXFUVETVULog2Z5stv1oVpt90EJ9L4mgsLMarlzPTERg4K
         5rW6AJmgtpgRf0bj3xupuofa29KcIjJ8YtSOpYnSrErzPLvS373SK4BktQMgTtkq8gGL
         R49QY7AowSmk3VOfT9ROLAu5bMmiX71UT4RccK2gXbICNqpq6uueWmwuzgkaCiBlF13r
         2Eow==
X-Forwarded-Encrypted: i=1; AL+hErG/drg3yJk9d0PUEUdqWkvGcm6jxNzn4VmRFnqZ26a+nwWyvxNasfCKpLVhX6/SOPNw/zfDLBRqdjM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJOvEjsNX0aJddR2P1MjuHlHRU1ZzXMihCLMYZh47LRMB6JjRL
	bPbYC9pMLwlt7wkavwyLONhohpxrAAdcCPMZoWsojBR41cw3pYcFjp+tf1Xlz/+HfqjtXj4RoBp
	TEMxuZ+FlNlrME/bws4aGG/VieGEkWpQ3eXPmuWxSNdD5YLcrMXAJc3y+v08Tioc=
X-Gm-Gg: AZFdTZeoJkZt+XjChxFktxhzi8vQ9Tm42OkOcyeAJ1/XdYTCPsSElPCWiW4dt1vkKyS
	lVFpZaBTPCD2dBoauEZgA8mn/IMM96Ad+xCDj9rIf/7tur84Jdv1sVREyVBiei7GUXlg2Yom2d9
	X697BV6Lmkoe0rBTN99Ka687E+gxZVLs9asnV3VaH6NRauqNVxjk2ZTtdRKr2odzKnAjbpA0D9r
	jAmBw8mIiV/GUjpdNvUx4piaOdeEvTThyM2snXv3E37PshmTpfIJKFqn+eJb9qpZT3Dw5+7FBhv
	19JKGGogT96LWmzQyK//fwhamc74Xy+iRXndFZ3fpV3yXlHvDaOFKSeijWi5qxHVYujbtYJVfkI
	SaRegec2TYzRDLSSB2lElfM6TnqAvKvjf20+2SVqTvPCLmTwo9KGWQHXC7IM4aLCS53+QNMCwyA
	8dDWsCCrl8UIWLq2kpkg==
X-Received: by 2002:a17:902:e544:b0:2f7:23cb:d1fc with SMTP id d9443c01a7336-2f723cbe279mr27765505ad.31.1797852645068;
        Mon, 21 Dec 2026 03:30:45 -0800 (PST)
X-Received: by 2002:a17:902:e544:b0:2f7:23cb:d1fc with SMTP id d9443c01a7336-2f723cbe279mr27765225ad.31.1797852644488;
        Mon, 21 Dec 2026 03:30:44 -0800 (PST)
Received: from [10.218.42.145] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a072dd7sm44842075ad.0.2026.12.21.03.30.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 03:30:44 -0800 (PST)
Message-ID: <cd8421df-39ec-4e53-8bd0-b71a60c415b0@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 17:00:40 +0530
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
Subject: Re: [PATCH] PCI/sysfs: Hold device reference across
 device_remove_file_self() in remove_store()
To: Gaobin Huang <huanggaobin23@semi.ac.cn>, bhelgaas@google.com,
        linux-pci@vger.kernel.org
Cc: tj@kernel.org, lukas@wunner.de, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
References: <20261221102306.85428-1-huanggaobin23@semi.ac.cn>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <20261221102306.85428-1-huanggaobin23@semi.ac.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NZ5zRGD4 c=1 sm=1 tr=0 ts=6b290de6 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=4wIvLBteUje-3LSWEn0A:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: PHHO7Fm__74OwkLlqpXbFiZcfpm8GIqU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyOSBTYWx0ZWRfXzJR9G7ZFxGqq
 HqEMs9DVpZMkXI2YV+fU3qPuGOIA6hBsClMNl7efDwqsV8gRpiW8+o44dRfNjqf/RnCVcQc68Sj
 g2K3bSo0oTi/SdSQ+dLm/z7R7lcmQOYmnfCCaEDDEKz7Ek4pFeZEl8mMp7O0fbDy5l47DAgm9jo
 mg72oRvWHrbtko/70tj6hbB+Q+5+Jgal2FBLDmi6svkNBI3XUKydQ82WZ7JvF1Nf5OmK0g5S6nh
 +Y1FPcgnH0a2jR4ArpjUVeVoBOhBsvUWf8fcJVIqZnceYnCAyrJWriCib5208EWe9GVlT5+1AxC
 JDbT5eV9CQbCT83njw3YwxqXzGlhx9Uw9FLZzoXdlCR4RxjJjJ5ffXszQrTIMkBoGezyFLfZUmb
 +4XvmTdeiNjdGAuQDKVzNFpvg1G8Y4VHpZXdmJvG2dMfafyazQC5dgtql5J53Hjl7sYHGmP1vdk
 xcm87jqFPYQW4XFwtFA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyOSBTYWx0ZWRfX8fAonwkea9wn
 V5EuWBbiT82qTmG4dCW2gqHb/Vrcma9SrD6nKR8IRcUFMshpvShO1/SdVUkt6Yq+w6oMcJlLKCg
 Xoij/ykTpFsdyS6ltPB1Z3aXXIERihw=
X-Proofpoint-GUID: PHHO7Fm__74OwkLlqpXbFiZcfpm8GIqU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 bulkscore=0
 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0 spamscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210029



On 12/21/2026 3:53 PM, Gaobin Huang wrote:
> Commit bc6caf02ccce ("pci: use device_remove_file_self() instead of
> device_schedule_callback()") replaced device_schedule_callback() with
> device_remove_file_self() in remove_store():
>
> 	if (val && device_remove_file_self(dev, attr))
> 		pci_stop_and_remove_bus_device_locked(to_pci_dev(dev));
>
> Unlike device_schedule_callback(), which took an explicit kobject
> reference before running asynchronously, device_remove_file_self()
> breaks the kernfs active protection on the remove attribute without
> holding a reference on @dev.
>
> When remove_store() on a child PCI device races with concurrent
> removal of an ancestor PCI bridge (e.g., concurrent writes to a parent
> bridge's and child endpoint's sysfs remove attributes, or hot-unplug):
>
>   1. The child remove_store() calls device_remove_file_self(),
>      allowing device_del() on the child to proceed without waiting,
>      and then blocks on pci_lock_rescan_remove().
>   2. The ancestor removal holds pci_rescan_remove_lock, recursively
>      runs pci_remove_bus_device() -> pci_destroy_dev() on the child,
>      and drops the last reference via put_device(), freeing the child
>      struct pci_dev synchronously.
>   3. The child remove_store() acquires pci_rescan_remove_lock and
>      passes the freed struct pci_dev to pci_stop_and_remove_bus_device():
>
> 	BUG: KASAN: slab-use-after-free in pci_stop_bus_device+0x1c/0xd0
> 	Read of size 8 at addr ffff88810530e018
> 	Call Trace:
> 	 pci_stop_bus_device+0x1c/0xd0
> 	 pci_stop_and_remove_bus_device+0x35/0x70
> 	 pci_stop_and_remove_bus_device_locked+0x1f/0x30
> 	 remove_store+0xf9/0x110
> 	Freed by task 117:
> 	 kfree+0x179/0x530
> 	 device_release+0x81/0x140
> 	 put_device+0x24/0x30
> 	 pci_remove_bus_device+0x1c1/0x1e0
> 	 pci_remove_bus_device+0x64/0x1e0
> 	 pci_stop_and_remove_bus_device_locked+0x1f/0x30
> 	 remove_store+0xf9/0x110
>
> Take a pci_dev reference with pci_dev_get() before calling
> device_remove_file_self() and release it with pci_dev_put() after
> pci_stop_and_remove_bus_device_locked() returns, keeping the struct
> pci_dev (and its pci_bus reference) alive until removal finishes.
>
> Also return early in pci_stop_and_remove_bus_device() if
> PCI_DEV_REMOVED is already set so a racing caller that loses the
> pci_rescan_remove_lock does not issue spurious config-space accesses
> in pci_stop_dev() -> pci_pme_active() against an already-removed
> device.
>
> Fixes: bc6caf02ccce ("pci: use device_remove_file_self() instead of device_schedule_callback()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Gaobin Huang <huanggaobin23@semi.ac.cn>
> ---
> Tooling note:
> Surfaced during automated QEMU/KVM lifecycle testing.  An AI coding
> assistant helped draft the initial analysis, patch, and changelog;
> I reviewed all code changes and verified the fix under KASAN+LOCKDEP
> in KVM.
>
>  drivers/pci/pci-sysfs.c | 9 +++++++--
>  drivers/pci/pci.h       | 5 +++++
>  drivers/pci/remove.c    | 2 ++
>  3 files changed, 14 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/pci/pci-sysfs.c b/drivers/pci/pci-sysfs.c
> index 1f21856aa..a8323be85 100644
> --- a/drivers/pci/pci-sysfs.c
> +++ b/drivers/pci/pci-sysfs.c
> @@ -515,13 +515,18 @@ static struct device_attribute dev_attr_dev_rescan = __ATTR(rescan, 0200, NULL,
>  static ssize_t remove_store(struct device *dev, struct device_attribute *attr,
>  			    const char *buf, size_t count)
>  {
> +	struct pci_dev *pdev = to_pci_dev(dev);
>  	unsigned long val;
>  
>  	if (kstrtoul(buf, 0, &val) < 0)
>  		return -EINVAL;
>  
> -	if (val && device_remove_file_self(dev, attr))
> -		pci_stop_and_remove_bus_device_locked(to_pci_dev(dev));
> +	if (val) {
> +		pci_dev_get(pdev);
> +		if (device_remove_file_self(dev, attr))
> +			pci_stop_and_remove_bus_device_locked(pdev);
> +		pci_dev_put(pdev);

Since pci_stop_and_remove_bus_device_locked()has multiple callers, have we
checked whether similar races are possible in other paths? Is the reference
handling required specifically in remove_store()because
device_remove_file_self()drops kernfs active protection?

- Krishna Chaitanya.

> +	}
>  	return count;
>  }
>  static DEVICE_ATTR_IGNORE_LOCKDEP(remove, 0220, NULL,
> diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
> index ba3c3fddd..71f9eaa31 100644
> --- a/drivers/pci/pci.h
> +++ b/drivers/pci/pci.h
> @@ -840,6 +840,11 @@ static inline bool pci_dev_test_and_set_removed(struct pci_dev *dev)
>  	return test_and_set_bit(PCI_DEV_REMOVED, &dev->priv_flags);
>  }
>  
> +static inline bool pci_dev_is_removed(const struct pci_dev *dev)
> +{
> +	return test_bit(PCI_DEV_REMOVED, &dev->priv_flags);
> +}
> +
>  static inline void pci_dev_allow_binding(struct pci_dev *dev)
>  {
>  	set_bit(PCI_DEV_ALLOW_BINDING, &dev->priv_flags);
> diff --git a/drivers/pci/remove.c b/drivers/pci/remove.c
> index e711ac1d4..e61dee324 100644
> --- a/drivers/pci/remove.c
> +++ b/drivers/pci/remove.c
> @@ -126,6 +126,8 @@ static void pci_remove_bus_device(struct pci_dev *dev)
>  void pci_stop_and_remove_bus_device(struct pci_dev *dev)
>  {
>  	lockdep_assert_held(&pci_rescan_remove_lock);
> +	if (pci_dev_is_removed(dev))
> +		return;
>  	pci_stop_bus_device(dev);
>  	pci_remove_bus_device(dev);
>  }
>
>

