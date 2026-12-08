Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701611;
	b=ySQ7IngMzlS3n6hVY/gIZh+vaLOuQLI8zXVTs2+XgAAFFcPwSED/2K95B3KdJVAcKe+Z
	 X7NQiwx5nTDsy0p9//E6VdT5kSBqzJBWaqr+h5DnweS8Z7/Gd9n0OtjWsLCKzFmRSnXXD
	 a/gyBwwA9m0CJdq5jMM5TeewPE32ZLVT0nz4tp3k29QFInKj9t5IWeIqLuFmZJYEVooHh
	 wcr54AtypFQWzVbmY01JRcvheys4j4Na44LFMB52c0k89kraLYAbLKLX7FwbS4cr7xN0H
	 0qG0ip6IBzomojYJX7zeqJSltleRY53kGSuXfqSpk2JbZ8yFEWRLF5mr1KzxBQkK06g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701611;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=UiGOsUmkxj5xuRK3AsV/ucEzDn7WD/r1Kn7VSVBPzVo=;
	b=S98CChYFSb9IcedWlczMGFFh5vZbSiH5dxstReNv8+BUd26UnHfIf7ZRUSBl16yJV50o
	 Yl2lJ/42jk+qGmTDG0E6KbDjJj+uDiQ/CzK5H3aa3sigBEPGxPCOO3Wc7ySXSYXOgNoa3
	 EX/54RPgMxpPmCVkD4sBI7i74ukN4UxSPLmcA20Z4oxvBb9lHEHZGGJn4VQaxQQY82hfP
	 fXOrm0FQqKr81iSgsPZUAfqznvyAkn8MoEP7vMiF6yKRhAqIJ9vRmZpyC33EsaNmXVbtJ
	 dVVaQJoarL2rfYJVspMq3uB3/LetkCt7Fc2tOslodENbNDNgcaG8WO/60An0Nx3jJNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZqTk6VeU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TmPzsdYO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F106C606A32D
	for <linux-pci@vger.kernel.org>; Tue,  8 Dec 2026 03:46:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F106C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZqTk6VeU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TmPzsdYO
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDJW34098315
	for <linux-pci@vger.kernel.org>; Tue, 8 Dec 2026 03:46:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UiGOsUmkxj5xuRK3AsV/ucEzDn7WD/r1Kn7VSVBPzVo=; b=ZqTk6VeU3+hIia0I
	ro4hxrhBQUGQiFZU2GGTFY04D+S2O/Y2PwcJ3nl0CXIRjwfCEeu3dh2cbZvUmBVD
	XiGol0jjQnxO9qL9gLRlLip1b/j9ZPvMYfMLa5TgNg7LVS1oNN/yjsSmgME35FP/
	dDxfkYFQyzWJRtKDE8/1XYrIfd+SWNnMCMSeon2WDPJ0QCkMBjqtk6K3Vp4KAVqN
	IXrs17rZteoTEeosvpR5sJ6hO4NoK2unlumsohRIIUW791mS3PcU9HaseCP/cXT+
	bZ0VwUo4c6VDQioYs7gqpPabTm2D5H6zrpQ5VKXzphjs6M9taEn47qF/7rMqDVFf
	EdXYbQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je58fh139-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Tue, 08 Dec 2026 03:46:50 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f1426c0ee8so56385865ad.2
        for <linux-pci@vger.kernel.org>; Mon, 07 Dec 2026 19:46:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796701610; x=1797306410; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UiGOsUmkxj5xuRK3AsV/ucEzDn7WD/r1Kn7VSVBPzVo=;
        b=TmPzsdYOHWkGfP3WaKe5hQRE0dm04uVZY5a3g/eEZCIo1JMbKwDgOPMHT5bLMsEImR
         1dJ2KXwloO0gD9Wwvk/x/rqzslbxyEwsQiMnhwGjwDauMLn2sgih9aBS6nbcrFpqOcxI
         iHc+hN9yIaRLreXL+mi40RBI/GLoWSpa6Q9rWaaWXMYuAUHwGjjVGcl3qs04iC4o4wVW
         jTeDc7uTcaRB4OaaMJSSlTFrlstVN6D/rTTVXN68Q/US7UTImyJM5/UuqsrQm5Eo8uO3
         8NTD4fmvfM3jyp8w8Ji3oFeWLVLSYZQElUOxe3Cp3srXxZrhZ7b7vsO2q86XqNWCiIO7
         XheQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701610; x=1797306410;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UiGOsUmkxj5xuRK3AsV/ucEzDn7WD/r1Kn7VSVBPzVo=;
        b=AzZFoB3nD7Ot39Y6HcxNqCxjMGaClaMi4Ea6olOdvfNTUi1kGAPV+45e58vv9NPaj4
         s4GtFLKFJHQ4OyOaVHjRv6d6oKB3lenlv0nQnkUtfOSwlPyKi1ZUBUwRYqWz+8kC1/j8
         Rljx05Ppb8NJF2jslcvFbyJjiWQ5BmOtkeDjPjD965ltRG6mDEIvQbZX6HW5X34F7xP4
         lW5IlDZNrjLn6wcZjjpqYOhvMHuHJO6BfzR0mI3oAPpMgf6Z8myiYqbTteDKL5Y03ya3
         uNEM4SXx67ZD/NillXGKZCtxguRSoPlM+sgL/tyU39N8H4eLH+WE6eVUkMkWl+cOBDQo
         ED0Q==
X-Forwarded-Encrypted: i=1; AL+hErGRQ15+VZdZn4gNkJy41QRDyGChLzgpyEVKv2P8cRETcYRAF4M4HIqUFy1eJghejlskzIyEIWEFbiE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXxx6p6D3d27UjoqdGx/BG5oV6DFi7XHknCJ1O75OeNNi/uYV0
	DlBvKTybIg+Klyi0Hy5iGDHUdG5Y+bKUwtguQkzk1xCqy4sFOw2ggNQNagqZrs/gi5gXeAQsF6B
	xs0MfF6UjqCbU85Hp7QQHjKKGhloF+GHUJTWMT8CvlZW12A2svrGjqpwLhDSEBOY=
X-Gm-Gg: AZFdTZd4ke+xzkbCj4mdC+OIL95Lvflv2EbbUTwapyXIVcL/pH4rVvoJjl+OE5IGbRr
	H4LdDH6LfSi+QwfK7mE/nM1KU7cFQ0PBJKm9UsS5b0H+0MES7UQPh1OHwFGcJo6sUTVA24+rIqb
	4lJVtsXK0WanGvu3yBk/UqI08hgOZH2oQHtt8sGuPh4z2dn0bo4guGBLtNZ3mAJc79pq6uUvbCy
	vgC+lYZZXPMMQckEF1O/pmG2XOEY4aEdlF+wdelk8dlwkCcw9WSSh9uf8rtnvkV8kCK0Q2gzXCQ
	CTTrcHSt9ISo70i8LG/pRPN8UTNkfrMQXNzk7fSlENId/MB7yahRMzzYVFNNnmfsrPDrnEyWL+8
	nFiWNMGdEC4UO1brq+ewFrDoVHSklyeYgzN1fPVLxiKTIwmiPKaTZFR+EHhzqy69Zi1LBkyuwRO
	5Q+n+D
X-Received: by 2002:a17:902:e847:b0:2ed:352d:c619 with SMTP id d9443c01a7336-2f1ba1f1085mr155253895ad.46.1796701609618;
        Mon, 07 Dec 2026 19:46:49 -0800 (PST)
X-Received: by 2002:a17:902:e847:b0:2ed:352d:c619 with SMTP id d9443c01a7336-2f1ba1f1085mr155253785ad.46.1796701609220;
        Mon, 07 Dec 2026 19:46:49 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793f321sm58800275ad.46.2026.12.07.19.46.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:46:48 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 09:15:56 +0530
Subject: [PATCH v2 5/9] clk: qcom: negcc-nord: Register set_hwmode_dev
 callback for USB GDSCs
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-usb-pcie-gdsc-suspend-v2-5-9d9ef2e48434@oss.qualcomm.com>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-pci@vger.kernel.org,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-GUID: wy0C-zGrh9dicbtmzsgPjSCESZJLNue9
X-Authority-Analysis: v=2.4 cv=bKyDs/+Z c=1 sm=1 tr=0 ts=6b177daa cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=32r6SAiQXB6oHuvut_cA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfX5QzQieMj3tMZ
 6s0wXCiJhw/4EvAw5Srydqk7E5WN6R3sIV5A4Vxzh8cUDYVQ+8ttv31RVsa2WoqOW99QGhnIcaJ
 NWB81Qg54w1Yzgddi/MrxkpcsE2TTak=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfX2LHHsk9vYct4
 jPYIi9r7HplPDHoLS9rgsfaRlcGcIH0cE7Z42F9+CrPQAgkLy+pTg+nHKgvUPKUV1oCgWyjDXsb
 ce2XoQPhLXzo74ZvLGhDZAF1uidHea43ZGXjtWZzE8vcuvxCa+l3qnTFIXWmWSoZpnKGYHYlrl6
 VBJ97rL7USF/uUpDJ3C8ZZUHoMMaqC5dvC7hfaF542ZLLkgt8nSZXhw1gSkiTdbq6LJAOrLDh8+
 AS9Jlyfo6a2BP8qj6hNZQYgvi8HdoUhIoN/SAFND92YmyebjBkA7abMH06HCEk4wJePhWK2O2z6
 l4+5pFQWCYHEB3PyBbD2opDsRrgzdtoGVLo4a7EScuSvwRA+30D7dBkvBAQ1LPwOPsl8En3ceSt
 HWj03bQUUiy8YRxuoV3V5293Guy4vlCzxy7RvV/kuhI35Gck9H96iVAuCQS06Fs04EY07HKeIU/
 qL+2q7L+272AS4PaZBg==
X-Proofpoint-ORIG-GUID: wy0C-zGrh9dicbtmzsgPjSCESZJLNue9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 phishscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080014

From: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>

Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB GDSCs to
allow the USB consumer drivers to keep the GDSC ON based on the
requirement in USB host mode.

Signed-off-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 drivers/clk/qcom/negcc-nord.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/clk/qcom/negcc-nord.c b/drivers/clk/qcom/negcc-nord.c
index 0e33737475d98f1c37853a5e234831d03dd50aec..78b5f551d61d7f8a5d363adb1f364135ffe1b3bf 100644
--- a/drivers/clk/qcom/negcc-nord.c
+++ b/drivers/clk/qcom/negcc-nord.c
@@ -1711,6 +1711,7 @@ static struct gdsc ne_gcc_usb20_prim_gdsc = {
 	.clk_dis_wait_val = 0xf,
 	.pd = {
 		.name = "ne_gcc_usb20_prim_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
@@ -1723,6 +1724,7 @@ static struct gdsc ne_gcc_usb31_prim_gdsc = {
 	.clk_dis_wait_val = 0xf,
 	.pd = {
 		.name = "ne_gcc_usb31_prim_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
@@ -1735,6 +1737,7 @@ static struct gdsc ne_gcc_usb31_sec_gdsc = {
 	.clk_dis_wait_val = 0xf,
 	.pd = {
 		.name = "ne_gcc_usb31_sec_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
@@ -1747,6 +1750,7 @@ static struct gdsc ne_gcc_usb3_phy_gdsc = {
 	.clk_dis_wait_val = 0x2,
 	.pd = {
 		.name = "ne_gcc_usb3_phy_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
@@ -1759,6 +1763,7 @@ static struct gdsc ne_gcc_usb3_sec_phy_gdsc = {
 	.clk_dis_wait_val = 0x2,
 	.pd = {
 		.name = "ne_gcc_usb3_sec_phy_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,

-- 
2.56.1

