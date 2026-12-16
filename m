Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413528;
	b=yBNIbLlmyE5ZYkY2HjSUjNPiGhi8v+z/1vOLl2BXZKmGDIYcMpRIcOAf/m8JoYw2Mp9X
	 ZRpBAfk+/vVn29Lerv5wNC9ZeLEypwtNdBOtg3XgCvzgOPGJkyMRQJ99XY7h1wZUL1Oh+
	 hLUuxc4dNDyCOR+9ZFAdgkzVeIry4p0R1HuhNU9q6Hvol/GF4eMRRQtlmOXcFJmRA7eMA
	 o3F7ToQsYXzdbW6TO1Eit7D+QodFUFpaexvYtlmdWp9NQC/e7SDzX54RQ4khAX50VN8J7
	 wwwKCtaNzA5XArOYkzeN6IGPF9PJcvG0oPnIZniRTe7M4oW6hBlWByGwwdaiskwZeCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413528;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PssMmTnKMhMbbhw1wuOwfnCBkjf4oDdUY4s4cHVFNp0=;
	b=BtK+ktt7xvxIrPUYt9GzGjs161ARDaGbMWhEcSdJrYukAuPLIiJV4dUvgJLLgTO0o8J2
	 Rs8DHfO8PoHRo+eUbLwtQGlwlFNyBBCEhTM4oaZrL02t3FbMB7RW8SI8yU9AemxnbE+Bu
	 hyOkeO7Wdul8o+euf+587/HoWcStW+70lhuiiBYMzhgmTzioCeAkftfMP2N4XaRNpvW1E
	 eqZ/9vj6VYxxZ7R4XOL1E6SSif6I2H/y+kEDi66SvOygAFAXlDRNKtJRm9r09zLuPdTrB
	 bev5SbMmF3OC6xzXm7XoiMVajx7VLJEDQGSa8Uzbzmvllwo+kb63S1fBZdM6S5VlFoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jUjANZ8F;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JL1v0s19;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A531E606A320
	for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 09:32:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A531E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jUjANZ8F;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JL1v0s19
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BKVP3034813
	for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 09:32:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PssMmTnKMhMbbhw1wuOwfnCBkjf4oDdUY4s4cHVFNp0=; b=jUjANZ8Fhp+QW89m
	XMloROTf6T3v9Yudd7iCYgjXsyGId6luN6pZFQrU1ZxdOgiGKNraGku3Z867FM/M
	vaf/oDpug9+sK+qPmKWbQvIeJi2AyTFrfl5dyWTGdaLY1SV45jZ+j3RQqoXhK3W5
	0vW2LJnR8OpiJguvb6s2cGyFx3ftgYM/5laeo3LfG7qR10NgH+22dP1nBEKZHV2b
	Iu54c9jI9mWRdJx0TMxv2ydotChH4912ZLtaOAUxiGvd5zmD4D6uKWFHAWKC8FAS
	tJaWreM+PujrBuXcCPH+ld8of87aria45kYTRmB7wP+wzNZHnsKl6O9D1yzffOtQ
	6+Ha8Q==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkfx7t3uu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 09:32:06 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdb91e288d7so1459143a12.3
        for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 01:32:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797413525; x=1798018325; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PssMmTnKMhMbbhw1wuOwfnCBkjf4oDdUY4s4cHVFNp0=;
        b=JL1v0s19SvbwH4OZSETzC0Liyum4z0YwOmiJWu3gAHiBzkIvsyVGJVCV4DPXHAVUNk
         YL7okJAR30S/6YxlKZGbeBocgb/FYgKvFNcP7C5U4Cx9wP2UyHmVHzi5stOCeraCztBX
         dcII7NfMUOmai15Ez81raP9iPKl3kaxLiNCPFfl+egYb1zZ+iE4Gzd5DLzk2jNbn60Kf
         SP4jxUSiBB9THAAA6EUretEe2kylJCdHXjAB29hlkDak5OYbQB9GfTQVdo/NCGYTMg6G
         RfqF7sHhlQi4stLDWKeCmwU/VfAAN5+HnvlUNnA4luUlofh0ZSub/k45DSG1+78mjH16
         1ItQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413525; x=1798018325;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PssMmTnKMhMbbhw1wuOwfnCBkjf4oDdUY4s4cHVFNp0=;
        b=oIP3feGdr5iLZIfgRPikt+78XWxdjXI/fmUc5kjf/UXBaf0Y5F3zCoVnuxEt+IAl5x
         D0/VAZ/WeGiI/q0mOsRECD5gM8vOYhQ2DQA+KA07skomPUYV/oZQuqhMzLDgkk3IJX8K
         IzOC5B/H0IhqrbSXXBcJn1ssHnyQs+3wEMTEjnP5GNOQvFlDcEtxwrsCpxvdjelc2f0t
         YxUXLM9q20WEuTqPcKsYMKaEhz3LFs0eS6uNNOurBLWSHeMvXjlnnaa4aU/VbGbNjdgD
         ydEDFq6y5TJa7jcKEeEZiqRQdWsnmxLEVVewT9e0dkBqR2etAKz6VvRD7XidtOINnozD
         4XfQ==
X-Gm-Message-State: AB4q+uFAv/7Zhhjwrcco4nulrwxb4aaL7BYk/pSyLVFGZlzb6owamOze
	DQpmSMuZrzo9xd8KtTxClPCDOANpeM1C9wjCkJsPdUjaz/jUZJ68VH1ypsob9DcSMGj4maJ7muE
	TZLqqvzd/fQQ3YxF/LdJA95bCcbdPRtvrcXcY0F2yCMWbsZJUZ22+ksC+e9k4a+O+MBGBXeA=
X-Gm-Gg: AZFdTZe/bjl8OTiwEe4y2kCI+B3acpl1NeioZoyEqmQ9ytMgroOp9ipUvLX9wi6N4QM
	X8PpqzjJUkJozS9bG1xk5MWo4ZoGJKskdZInqSyJVxEKWoLN9T6bvQRnaHceHmv/kpKysYO2uAy
	2bbHHvIeZsSkHOkoOCywEWzbNGtU2slEnb0Pj8OLu34VbLmWhl78W034y15X+NWaaRfcXyS1F+z
	scOu89tHnyLpO+zJihkR9kpft1HNx1i7W2H/e8dzIjOErPlhpvjNzk+OVHFKwSM+Zf8x+JO7cXh
	awUc6kaKhEIiQHD67QmU2WnDNG4YoLEsDCTVhgXi2ki+4u+Au567SUwnPuHhytzGJ6Z1eQkThcq
	Z8kGZcMRoJo/gfLgsSHjuApP97Z8lItK/0laQR36mP9Ab7OBAdSfyFQCc8j6r9uTCxRhZlx0v56
	ORxRJGe83oa9KlWdHh
X-Received: by 2002:a05:6a20:7f9c:b0:41d:bb2:654 with SMTP id adf61e73a8af0-4285fa91accmr1751538637.43.1797413525312;
        Wed, 16 Dec 2026 01:32:05 -0800 (PST)
X-Received: by 2002:a05:6a20:7f9c:b0:41d:bb2:654 with SMTP id adf61e73a8af0-4285fa91accmr1751519637.43.1797413524715;
        Wed, 16 Dec 2026 01:32:04 -0800 (PST)
Received: from [10.218.42.145] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3e6d5786dsm622223a12.6.2026.12.16.01.32.03
        for <linux-pci@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:32:04 -0800 (PST)
Message-ID: <4da56019-c0c9-4e2c-a365-e4ecabf1ac45@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 15:02:01 +0530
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
Subject: Re: [PATCH v2] PCI: rockchip-host: Fix hibernation with endpoints in
 D0
To: linux-pci@vger.kernel.org
References: <20261211-b4-rockchip-pcie-hib-v2-1-22ec8411a23b@iav.lv>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <20261211-b4-rockchip-pcie-hib-v2-1-22ec8411a23b@iav.lv>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzNyBTYWx0ZWRfXxxaQf2Kc6HcI
 iRFx7jh2mB3ncrzd2nuvHnz6xLYI1CO0AnvW7lPTOzEMJCDsMqxo+rUrHBrJqv2tQN4T0bISKP8
 EN/ncxfuaH6WZCS4zstSK3/jRt1/yFDB1MPiF7F1GpL1//ZCeniu9kWB9dtMTNG2F7y0Jpwpzcf
 kVnIyZteagtX3XTo62L0I6c5R9y0a+Is8nZt1UBig4IhOrLcuVy54Vc1uSACiEjaygsLiADRBNi
 1Yjq2GcVxWPwkTwkpGANlS2BaVncfu6s1tPNZrUZkS8cQb6gfAGVlVwmoPcMZPqZyfLRd13Nsa3
 ctu6l6meEKkFgHk8ruYC4PvYYB3PgRkd9pCgRY0VbxqOuBQy3Dk5uXKmcqqHtUYnCqwsJvKpXXJ
 gdmR1AUX516jtgjtd4Da3YbmXA6MQc4cK5D9C8M3l9fwR5ViOUeIyciQ4++foByUnIi9/g9N+29
 qwxYTQoaeye7o4ac7fg==
X-Authority-Analysis: v=2.4 cv=K6m3jCWI c=1 sm=1 tr=0 ts=6b225a96 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=Cdd8tpwexBtJawNWKYAA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzNyBTYWx0ZWRfX++FD1RmCRnDC
 KRMdHk7isrrTFNqehVtiEXVKn3+vqIZOIXVvcS+xYy5RAMYgp0fkXc6m0UXHAWzmra+7mzk02Fw
 QQZDFB1NgDN3CouOqd7u+EE1vLmtQV0=
X-Proofpoint-ORIG-GUID: sQnEdwbZnXZDeXqV4y-Q9K48Hs9S3uBm
X-Proofpoint-GUID: sQnEdwbZnXZDeXqV4y-Q9K48Hs9S3uBm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160037



On 12/11/2026 9:21 AM, Igor Velkov via B4 Relay wrote:
> From: Igor Velkov <iav@iav.lv>
>
> The driver runs its suspend callback on every system sleep transition,
> including hibernation freeze and the quiesce step of the kernel that
> loads the image. The PCI core leaves the endpoints in D0 there, the
> link does not enter L2 after PME_Turn_Off, and hibernation aborts:
>
>   rockchip-pcie f8000000.pcie: PCIe link enter L2 timeout!
>   rockchip-pcie f8000000.pcie: PM: failed to freeze noirq: error -110
>
> Outside firmware suspend, broadcast PME_Turn_Off and power the port
> down only if pci_host_common_d3cold_possible() allows D3cold for the
> hierarchy, and skip resume if the port stayed up. This also keeps the
> port up across suspend-to-idle with an endpoint in D0. Firmware suspend
> powers the port down as before, because the firmware may cut its power.
> On restore, power the port down and bring it up as on resume, because
> the kernel that loaded the image may have left it in any state.
In hibernation case why can't we force device in to D3cold even when endpoint
is in D0. we did similar one in qcom driver[1].
if we left the device in D0 as part of suspend, endpoint may still try to
access host and can crash, and in certain cases link itself might not come in
resume.

[1] [PATCH v2] PCI: qcom: Power the controller down when hibernating - Birk
Skyum <https://lore.kernel.org/all/179181074907.22199.10556821368232442334@pm.me/>

- Krishna Chaitanya.
> Fixes: 013dd3d5e183 ("PCI: rockchip: Add system PM support")
> Signed-off-by: Igor Velkov <iav@iav.lv>
> ---
> Tested on pci/next of 7 Dec with this patch, before the firmware suspend
> check was added (it is false on these paths), ROCK Pi 4A with a WD SN770
> NVMe: 5 of 5 hibernation cycles restored; s2idle 10 of 10 with ASPM
> disabled (NVMe in D3hot, port powered down) and 5 of 5 with ASPM L1
> (NVMe left in D0, port left up), the NVMe readable after each. Deep
> sleep does not resume on this board, so the firmware suspend path is
> untested.
> ---
> Changes in v2:
> - Broadcast PME_Turn_Off only if pci_host_common_d3cold_possible()
>   allows D3cold, instead of dropping the freeze and thaw callbacks (Mani)
> - Keep powering the port down on firmware suspend
> - Keep the callbacks listed one by one, now with freeze and thaw:
>   NOIRQ_SYSTEM_SLEEP_PM_OPS() followed by .restore_noirq trips
>   -Woverride-init with W=1
> - Drop the comment above the pm_ops (Mani)
> - Say "Fix" in the subject, add the Fixes tag (Mani)
> - Rebase onto pci/next 403f34154288
> - Link to v1: https://lore.kernel.org/r/20261119-b4-rockchip-pcie-hib-v1-1-05df24cc77e6@iav.lv
> ---
>  drivers/pci/controller/Kconfig              |  1 +
>  drivers/pci/controller/pcie-rockchip-host.c | 42 +++++++++++++++++++++++++++--
>  drivers/pci/controller/pcie-rockchip.h      |  1 +
>  3 files changed, 42 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/pci/controller/Kconfig b/drivers/pci/controller/Kconfig
> index d246bbe37948..5685b501358c 100644
> --- a/drivers/pci/controller/Kconfig
> +++ b/drivers/pci/controller/Kconfig
> @@ -310,6 +310,7 @@ config PCIE_ROCKCHIP_HOST
>  	depends on OF
>  	depends on PCI_MSI
>  	select MFD_SYSCON
> +	select PCI_HOST_COMMON
>  	select PCIE_ROCKCHIP
>  	help
>  	  Say Y here if you want internal PCI support on Rockchip SoC.
> diff --git a/drivers/pci/controller/pcie-rockchip-host.c b/drivers/pci/controller/pcie-rockchip-host.c
> index 1e1556e436b8..285429225efd 100644
> --- a/drivers/pci/controller/pcie-rockchip-host.c
> +++ b/drivers/pci/controller/pcie-rockchip-host.c
> @@ -25,8 +25,10 @@
>  #include <linux/phy/phy.h>
>  #include <linux/platform_device.h>
>  #include <linux/regulator/consumer.h>
> +#include <linux/suspend.h>
>  
>  #include "../pci.h"
> +#include "pci-host-common.h"
>  #include "pcie-rockchip.h"
>  
>  static void rockchip_pcie_enable_bw_int(struct rockchip_pcie *rockchip)
> @@ -844,8 +846,15 @@ static int rockchip_pcie_wait_l2(struct rockchip_pcie *rockchip)
>  static int rockchip_pcie_suspend_noirq(struct device *dev)
>  {
>  	struct rockchip_pcie *rockchip = dev_get_drvdata(dev);
> +	struct pci_host_bridge *bridge = pci_host_bridge_from_priv(rockchip);
> +	bool pme_capable;
>  	int ret;
>  
> +	/* Keep the link up unless firmware suspend or D3cold may cut power */
> +	if (!pm_suspend_via_firmware() &&
> +	    !pci_host_common_d3cold_possible(bridge, &pme_capable))
> +		return 0;
> +
>  	/* disable core and cli int since we don't need to ack PME_ACK */
>  	rockchip_pcie_write(rockchip, (PCIE_CLIENT_INT_CLI << 16) |
>  			    PCIE_CLIENT_INT_CLI, PCIE_CLIENT_INT_MASK);
> @@ -863,6 +872,8 @@ static int rockchip_pcie_suspend_noirq(struct device *dev)
>  
>  	regulator_disable(rockchip->vpcie0v9);
>  
> +	rockchip->powered_down = true;
> +
>  	return ret;
>  }
>  
> @@ -871,6 +882,9 @@ static int rockchip_pcie_resume_noirq(struct device *dev)
>  	struct rockchip_pcie *rockchip = dev_get_drvdata(dev);
>  	int err;
>  
> +	if (!rockchip->powered_down)
> +		return 0;
> +
>  	err = regulator_enable(rockchip->vpcie0v9);
>  	if (err) {
>  		dev_err(dev, "fail to enable vpcie0v9 regulator\n");
> @@ -893,6 +907,8 @@ static int rockchip_pcie_resume_noirq(struct device *dev)
>  	rockchip_pcie_update_txcredit_mui(rockchip);
>  	rockchip_pcie_enable_interrupts(rockchip);
>  
> +	rockchip->powered_down = false;
> +
>  	return 0;
>  
>  err_err_deinit_port:
> @@ -904,6 +920,24 @@ static int rockchip_pcie_resume_noirq(struct device *dev)
>  	return err;
>  }
>  
> +static int rockchip_pcie_restore_noirq(struct device *dev)
> +{
> +	struct rockchip_pcie *rockchip = dev_get_drvdata(dev);
> +
> +	/*
> +	 * The boot kernel may have left the port in any state. Drop the PHY,
> +	 * clock and 0.9 V references held in the image so resume starts afresh.
> +	 */
> +	if (!rockchip->powered_down) {
> +		rockchip_pcie_deinit_phys(rockchip);
> +		rockchip_pcie_disable_clocks(rockchip);
> +		regulator_disable(rockchip->vpcie0v9);
> +		rockchip->powered_down = true;
> +	}
> +
> +	return rockchip_pcie_resume_noirq(dev);
> +}
> +
>  static int rockchip_pcie_probe(struct platform_device *pdev)
>  {
>  	struct rockchip_pcie *rockchip;
> @@ -1012,8 +1046,12 @@ static void rockchip_pcie_remove(struct platform_device *pdev)
>  }
>  
>  static const struct dev_pm_ops rockchip_pcie_pm_ops = {
> -	NOIRQ_SYSTEM_SLEEP_PM_OPS(rockchip_pcie_suspend_noirq,
> -				  rockchip_pcie_resume_noirq)
> +	.suspend_noirq = pm_sleep_ptr(rockchip_pcie_suspend_noirq),
> +	.resume_noirq = pm_sleep_ptr(rockchip_pcie_resume_noirq),
> +	.freeze_noirq = pm_sleep_ptr(rockchip_pcie_suspend_noirq),
> +	.thaw_noirq = pm_sleep_ptr(rockchip_pcie_resume_noirq),
> +	.poweroff_noirq = pm_sleep_ptr(rockchip_pcie_suspend_noirq),
> +	.restore_noirq = pm_sleep_ptr(rockchip_pcie_restore_noirq),
>  };
>  
>  static const struct of_device_id rockchip_pcie_of_match[] = {
> diff --git a/drivers/pci/controller/pcie-rockchip.h b/drivers/pci/controller/pcie-rockchip.h
> index b5da15601b58..51877678d3df 100644
> --- a/drivers/pci/controller/pcie-rockchip.h
> +++ b/drivers/pci/controller/pcie-rockchip.h
> @@ -324,6 +324,7 @@ struct rockchip_pcie {
>  	void    __iomem *msg_region;
>  	phys_addr_t msg_bus_addr;
>  	bool is_rc;
> +	bool powered_down;
>  	struct resource *mem_res;
>  };
>  
>
> ---
> base-commit: 403f34154288a368cfbf97fc654ecfdb1894b60e
> change-id: 20261119-b4-rockchip-pcie-hib-004e1adc4042
>
> Best regards,

