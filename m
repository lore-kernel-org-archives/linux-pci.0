Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797573100;
	b=YI8hL0rbeWCMlBDqBb+eNUz0O13Ej8r4HyzLMaVpkSXw8n3HuXxk7KHhbcrQC1yQsSg7
	 vGHM3iuT/4KGTv4D/2+7KRD4aPbtvj1agAA7qamvd+VOzELHUe5kD4ugxnOuh5TmO+c+a
	 sVjSvbVSV/ixMmqRGfcqVrnXaK+1u1ihkMod3JSkYvGY2qw5NNGCuXMgwupu2yCws7tNw
	 aDSlHzh5CtxUJjY+AGBnyO5tCMmjKbtivaT+wZR9qC8S8m2VmjF1N00qmxwf7M7JOu4P0
	 XYLBvGqZ85oUkpXMoNa//HXuYnQs3YZm77czsz+FWn36tqrazHctqvZs5nwe6zg1w3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797573100;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pm0pQ5SMDfcqV2MkFJuV4xlEmY9ODqC6ta0qNA/L9zE=;
	b=lTJ8Mzj0igI4PByzkX5BvFXk/smELQ2fRHPbKV6Yzc4lbEA232TBrRAm+LCz7mhFN0Xc
	 g7KfXVFVpHxj0qg2oiZQAyOmVYu4OAP4q2r8fP22qbECQyAq548+andchPyJSUO82+ZcA
	 vdCvHNCOWJPyUMjjr1LZrwEr8oJOIgNA1tvAQMIwEJZ2EnNCTD37rKJU9GSjSILVw4b6y
	 +8AHYZOVl/n3wzH6WncGg66O4L97aidwztXc6Su9rSoNiP61olS0/iY7piNbpy4K30hGw
	 P7PGgD5d7kLr8Km2hiH9D6Q7ftsPtdnQHHOWXpmECvIZPOedL18NMafgeIEM+NQYWkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=THFFPt+N;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eVSoDenQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F845606A32F
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 05:51:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F845606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=THFFPt+N;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eVSoDenQ
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3ccQI2107338
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 05:51:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pm0pQ5SMDfcqV2MkFJuV4xlEmY9ODqC6ta0qNA/L9zE=; b=THFFPt+N4kl5PUb9
	7SeAhvgtoffHFMQ9sJKX+eDYPajYm7T+FcxWYmUPJkb6KeZpeCUHMBrc0YcqcNX9
	FSUIPcyfOFW5Z81mR6HgzZSteP4xzn6bADvN4f33Gj3XuPpN66A3LRkcI2FiS/Iv
	MbWh9L1WVj3LR81aoVf5YAlK7Noc16rLz6h+fIdgVYQ70PKRWZpilNOZEU6IcMqT
	O9eVTwKYER6H7XWlQ7ezuJdyuyrGf+iU226UtrH8TWL5iVCDr/TK3i1lC8sLuPJz
	9gr13rFzJJRzGSyGNmz5TAHRkWcnupRrdBZZmcuOfg2/+1sBkDk9qpQj8Xiq7c5R
	VxRnxA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp8821x7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 05:51:38 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b42c3dba96so2289609a91.1
        for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 21:51:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797573097; x=1798177897; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pm0pQ5SMDfcqV2MkFJuV4xlEmY9ODqC6ta0qNA/L9zE=;
        b=eVSoDenQ/AzBiLjZI4UcE8eBQCG4EFjMizeWiewc8Vw+L7jOlnA9cEkN7o4JdnSDv5
         xGYQJh+Q7GX8s2FlP3n2qBfL7jpqgNst93aIP5tCv2Li70eIxeGt/A5KDkUETaagQsE8
         3yKPVIdAT61VIDOhxCJdM+SbI+oMqtB4QZa367H8UbK7S6vYIb/YCrHIA4h1tv/4PTce
         1CddNqzPFa3OPJAuBB0k7WXUq9QasYAL0t8mfuEORv6ickvtuUs6DKpo+5AG5qEFHg90
         XGzzSm5AD2reSzR7OxZ5weWIx/WnTZUJ0g7l1z/6nqg3f6LHukfvM1NSH5cO12WBVQB1
         G5LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797573097; x=1798177897;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pm0pQ5SMDfcqV2MkFJuV4xlEmY9ODqC6ta0qNA/L9zE=;
        b=xGoKehagmIeBzJryhveQdxO/2gJtDBbVHSC9R/j8LzgGN4Io7Cvt222D7R3VNVkkcq
         UjmWyybkC3GtlESsdole204SktqBK5b4efsGW9DfASnOjTESISMZ7Se9W330/i4c7/iX
         5rpPOIEjKcVlbowl8cbKffLOtT2a5ILHiFcYgt7ar5gHvp3QxbHpEbicXR7gq1v+2B1t
         xkW9l03/xG1sIsKu1VBUMZfeI8LgXLTDP1rnVkAM5qNkFTNUgK1sc5ZQFAnjIdOLIPTH
         VAcPfz+OE1U6z1Q8O/saj+zf0Z7O5mkCi7bp7dmEsGWLK5kBkG6JT7XsgtNR8iRwn88R
         aPpg==
X-Forwarded-Encrypted: i=1; AL+hErEmwYgVezzo7WgMRpZMeCglDkXQYKVv3bRSgrqirQlJd43QSGYmDQQqPmOSvfF2/4bxKLUja/sDUXU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYkovFEjp7sIwPcZlaydavYTQV7u8DvuO4pn/ZuuFs/xI/014v
	xYB4l8Oz131fM2lASQHkiccsza3hJ99ZV+zOzPjTrWSDJci2GwJgTHVgO46xQ6/MeO36qbUKoXc
	tQ6LQjUR3eTf+d06Uo/0nolIiAL3ZH13FpMRqo3x82ySmBmKAw8yN01ppOKpHbzU=
X-Gm-Gg: AZFdTZcaeKaCH9kr+PpdRbK9QPz0G23FdYmWk8DDFLl9+ZP0Aga30zQIEJnTHZuIKQU
	8BFs5tEj6eaSZQIUQhQuwRbyBG1+HteZFHjlX4cMX22fnq5IbOWBp337/A8ZGRkFmmQQrDgFpFf
	KhnzaCJPJPUebUncVQX40yKVt5YQC1snoohHD0JVloxTHBBms3U/omh2tj0SlE7K1Kyrr5FMFpv
	OtpDiiO3JKU5UFSGjI4o1wRUphsO1FRJ5z4f6VGUOyz2trmvuJIHcZlx1h9sykPwo0ixGpXEZXY
	PYTdloZTCvTy2Hec9pENsrXG83Bn3eEfkM8pRqgMzkfZgOlbbe0ucRGpmsAGkqvCFMKwkWRXEFj
	EowWfZ35cg0ziVKW5KTuZIVMDHdTatzMozmNKRJmXyfyMeDFgXgD77mVaNZ33eGQSisRjbhawJ1
	2wJXCBtN+sDFbln4HG
X-Received: by 2002:a17:90b:540c:b0:3b3:adea:4b04 with SMTP id 98e67ed59e1d1-3b97023e326mr3041304a91.36.1797573096934;
        Thu, 17 Dec 2026 21:51:36 -0800 (PST)
X-Received: by 2002:a17:90b:540c:b0:3b3:adea:4b04 with SMTP id 98e67ed59e1d1-3b97023e326mr3041288a91.36.1797573096425;
        Thu, 17 Dec 2026 21:51:36 -0800 (PST)
Received: from [10.218.42.145] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b970a5a0dcsm6831820a91.3.2026.12.17.21.51.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 21:51:36 -0800 (PST)
Message-ID: <ba24ed04-1b7c-410a-b256-baf3e5707d53@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:21:29 +0530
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
To: Ryan Brue <ryanbrue.dev@gmail.com>, Bjorn Helgaas <bhelgaas@google.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Priyank Rathod <rathodpriyank@google.com>, Lukas Wunner
 <lukas@wunner.de>,
        Mika Westerberg <westeri@kernel.org>,
        Lyude Paul <lyude.paul@maintainer.cc>,
        "Derek J. Clark" <derekjohn.clark@gmail.com>,
        Mark Pearson <mpearson-lenovo@squebb.ca>,
        Timur Tabi <ttabi@nvidia.com>, John Hubbard <jhubbard@nvidia.com>,
        linux-pci@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
        stable@vger.kernel.org
References: <20261217-clear-root-pme-d3cold-v2-1-0180141b1de2@gmail.com>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <20261217-clear-root-pme-d3cold-v2-1-0180141b1de2@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: ODyvrj4grele3NItMlKqNuBSfARyleR0
X-Authority-Analysis: v=2.4 cv=EuNHPicA c=1 sm=1 tr=0 ts=6b24c9ea cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=NEAV23lmAAAA:8 a=bC-a23v3AAAA:8 a=pGLkceISAAAA:8 a=VwQbUJbxAAAA:8
 a=TBx1GJ9gzP7WOVstMhAA:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyMyBTYWx0ZWRfX9bzYvQalnUdd
 6GPlicUT1PntST+qBdULf0IU7WS7fseQxIvJxj1qJQtXwX/utWuhrBKbcw6S4q28DzhRzc6yXkN
 QO97vK+cfHxV2h3VdwzepHNAmRrmTu50scTqISAf1ukcNccoKSV8gBd0kgIKKcqdOJtgmO95RNw
 Cv2mW0TUA2VyxjVvUPtLtA7JI7ZQJW6kpA8a4lOC3G7CTT5+vCAyCEnh80nOYrChpy0MjSVn4fb
 x46yzxiFGZUvNsn73Uwpvr6l7XUkvYEzljzL0PxJkmJ0adjjHN8Fs30YrsQUZ4wAqbiqQ+Zqk+h
 DnknuyBuF+9eFS6QDsLR83JiaIqdC9EkjO8n2ZiQLTtfrnsqoQh9gjOH1e/B5w8e3WMWyfKFdNR
 +OfLC1U87VZe2RvGSLxpPKLAzbbL/OZapKRnQ6yxXrsQJqSiCTVktYoCHzg6IZFKTwMDemJBy02
 F1v17kyoPnRbKlgvIkg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyMyBTYWx0ZWRfXxFIrAq+3qerd
 T8i5KK6Zp9+QlIu5FziIiRsw2qafXAyyNzE9Zq8pWArSNMrdkQl6Udp7zZIRGxYYtrkBaUidLOS
 t5DCQhes3Ra3vEbBT5RNXz+gkjAaMD4=
X-Proofpoint-GUID: ODyvrj4grele3NItMlKqNuBSfARyleR0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 adultscore=0 phishscore=0 clxscore=1015
 lowpriorityscore=0 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180023



On 12/18/2026 4:52 AM, Ryan Brue wrote:
> On some Lenovo Legion and LOQ laptops, powering up the Nvidia GPU's Root
> Port from D3cold sets its PME Status, with the port itself as the
> requester. No interrupt is raised, so nothing clears it. The next runtime
> suspend then triggers a wakeup right away, and the GPU never stays in
> D3cold again.
>
> Clear it on runtime resume. Repeat this if the status is set again, since
> another PME may be pending. The port may also have reported a PME on behalf
> of a conventional PCI device below it, so check those devices afterwards,
> as pcie_pme_handle_request() does.
In this platform interrupt is never raised for PME if that is is case use
pme_poll.

I don't think this belongs in the PME service driver. This is a
platform-specific hardware/firmware bug, and putting a workaround in the
generic pcie_pme_runtime_resume() path means every Root Port with native PME
pays for it, including the 10x read/clear/udelay loop under spin_lock_irq(),
and the remove path has to change to deal with runtime resume racing with
teardown.

Could you instead make this a PCI quirk for the affected Root Port(s), using
DECLARE_PCI_FIXUP_RESUME() (or _RESUME_EARLY)? Both are called from
pci_pm_runtime_resume() as well as on system resume, so it covers your case.

- Krishna Chaitanya.
> Link: https://github.com/NVIDIA/open-gpu-kernel-modules/issues/905
> Cc: stable@vger.kernel.org
> Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
> ---
> This replaces the broken-GPE quirk I sent as v4 [1]. The GPE isn't really
> broken: it fires because the GPU's Root Port still has PME Status set from
> when it was powered up. Clearing that fixes the problem without a list of
> laptop models.
>
> I don't know why powering up the port sets PME Status.
>
> Tested on a Legion 16APH8 (RTX 4060 Mobile, Nvidia's open driver), on
> v7.4-rc7:
> - The GPU stays in D3cold after being woken, including after suspending
>   (s2idle) three times while it was in D3cold.
> - Plugging in an HDMI monitor while the GPU is in D3cold wakes it, and it
>   goes back to D3cold after unplugging. One unplug wasn't detected until I
>   replugged the monitor, but I've also seen that without this patch.
> - Skipping the new callback on the same kernel brings the problem back, and
>   enabling it again stops it.
> - Clearing PME Status only once isn't enough if another PME is pending. The
>   status is set again without an interrupt, and the port keeps waking up.
>
> The other models from v4 haven't been tested with this patch yet. It needs
> native PME, which I've only confirmed on the 16APH8.
>
> Only PMEs that the port reports as its own are cleared. In case one was
> sent on behalf of a conventional PCI device, the devices below the port are
> then checked, as the work item would have done. That takes pci_bus_sem
> inside a runtime resume, which resuming from D3cold already does in
> pci_bridge_wait_for_secondary_bus() and pci_resume_bus(). It only happens
> when a PME was cleared.
>
> The investigation and patch were done with the help of an LLM.
>
> I would appreciate testing from anyone with a Legion laptop experiencing
> this issue as well. Send me Tested-bys if working, otherwise let me know.
>
> [1] https://patch.msgid.link/20261110-broken-gpe-legion-v4-1-c672bb1c4d91@gmail.com
> ---
> Changes in v2:
> - Clear PME Status directly instead of queueing the work item, which also
>   avoids the suspend and pme_poll issues found by Sashiko (Priyank)
> - Check conventional PCI devices below the port after clearing (Priyank)
> - Link to v1: https://patch.msgid.link/20261217-clear-root-pme-d3cold-v1-1-c3f824b84340@gmail.com
> ---
>  drivers/pci/pcie/pme.c | 54 ++++++++++++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 54 insertions(+)
>
> diff --git a/drivers/pci/pcie/pme.c b/drivers/pci/pcie/pme.c
> index 4996cc4789f3..0ddcfae2ecc6 100644
> --- a/drivers/pci/pcie/pme.c
> +++ b/drivers/pci/pcie/pme.c
> @@ -10,6 +10,7 @@
>  #define dev_fmt(fmt) "PME: " fmt
>  
>  #include <linux/bitfield.h>
> +#include <linux/delay.h>
>  #include <linux/pci.h>
>  #include <linux/kernel.h>
>  #include <linux/errno.h>
> @@ -439,6 +440,52 @@ static int pcie_pme_resume(struct pcie_device *srv)
>  	return 0;
>  }
>  
> +/**
> + * pcie_pme_runtime_resume - Runtime resume PCIe PME service device.
> + * @srv: PCIe service device to resume.
> + *
> + * Some root ports report a PME from themselves when powered up from D3cold,
> + * without raising an interrupt.  Clear it, or it wakes the port again on the
> + * next runtime suspend.
> + */
> +static int pcie_pme_runtime_resume(struct pcie_device *srv)
> +{
> +	struct pcie_pme_service_data *data = get_service_data(srv);
> +	struct pci_dev *port = srv->port;
> +	bool cleared = false;
> +	u32 rtsta;
> +	int i;
> +
> +	/* The service is being removed. */
> +	if (!data)
> +		return 0;
> +
> +	spin_lock_irq(&data->lock);
> +
> +	/* If there are other pending PMEs, the status will be set again. */
> +	for (i = 0; i < 10; i++) {
> +		pcie_capability_read_dword(port, PCI_EXP_RTSTA, &rtsta);
> +		if (PCI_POSSIBLE_ERROR(rtsta) || !(rtsta & PCI_EXP_RTSTA_PME) ||
> +		    FIELD_GET(PCI_EXP_RTSTA_PME_RQ_ID, rtsta) != pci_dev_id(port))
> +			break;
> +
> +		pcie_clear_root_pme_status(port);
> +		cleared = true;
> +		udelay(1);
> +	}
> +
> +	spin_unlock_irq(&data->lock);
> +
> +	/* It may have been on behalf of a conventional PCI device below. */
> +	if (cleared && port->subordinate) {
> +		down_read(&pci_bus_sem);
> +		pcie_pme_walk_bus(port->subordinate);
> +		up_read(&pci_bus_sem);
> +	}
> +
> +	return 0;
> +}
> +
>  /**
>   * pcie_pme_remove - Prepare PCIe PME service device for removal.
>   * @srv: PCIe service device to remove.
> @@ -447,10 +494,16 @@ static void pcie_pme_remove(struct pcie_device *srv)
>  {
>  	struct pcie_pme_service_data *data = get_service_data(srv);
>  
> +	/* Keep pcie_pme_runtime_resume() from running until data is cleared. */
> +	pm_runtime_get_sync(&srv->port->dev);
> +
>  	pcie_pme_disable_interrupt(srv->port, data);
>  	free_irq(srv->irq, srv);
>  	cancel_work_sync(&data->work);
> +	set_service_data(srv, NULL);
>  	kfree(data);
> +
> +	pm_runtime_put(&srv->port->dev);
>  }
>  
>  static struct pcie_port_service_driver pcie_pme_driver = {
> @@ -461,6 +514,7 @@ static struct pcie_port_service_driver pcie_pme_driver = {
>  	.probe		= pcie_pme_probe,
>  	.suspend	= pcie_pme_suspend,
>  	.resume		= pcie_pme_resume,
> +	.runtime_resume	= pcie_pme_runtime_resume,
>  	.remove		= pcie_pme_remove,
>  };
>  
>
> ---
> base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
> change-id: 20261216-clear-root-pme-d3cold-cf89b0c5e563
>
> Best regards,

