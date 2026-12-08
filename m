Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701636;
	b=hxwQjKc6c5JFHjInJ/CM2CanckNdm4b+Bi6raUutscA7dCbdsxd7gmi9F+f9dktuUJ8R
	 KLD0maaUzZwbmdDfF78xuv8y2mp/asqsuihtxEF15s7K2dh2mgthZWrF5iWdtMjI747Q4
	 gfrUdD5FobVHRegKEwhJeJ15irCkIk+HbYqc39AznfRFXLPHsz8h1VLBFYNgbuO50vzfj
	 hImMSW2vgHpCSvr/QUYHyi6KhMKRkYVKZcaQ384sIruhkans7pOyDq4/Sr+wFavVaHOTr
	 BbR7Oy9qbS2QnOZ5GqlvIxa9bAtg/vZJhDO/cuOM3SsAWD4edDmNoRQ+iOXckSdz8jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701636;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=mduwqQXpQj3hq5XtQrtsqo1b8IdjaouPRgvdZB2plhk=;
	b=wlu/tU0prCw7FWp04VBGZeJMxWNhv/NtqWc6WuDVTEiNh3MBGECmhLk2fBwXj35sTpOj
	 y+FLOxbBKo0aBSvr19asbZNCBjADESVrAKtf4eoj3Mf5zRu0Dyr7754evIKvdLxads1YM
	 PFt8aRijB7utWiIOec2t3DSihcOBry31qW2Fwlo5TcQgYXGlZNDrBDyeXAyuadMYuU0bY
	 TuAFqsOhJzeoHVjEmpPkqpbV6qbzJZ1OFukfdc5gg4BgS0y4z4ixhD93KpXQPvxDIx3pa
	 RecCtwGLSyeoPNMeWDuyIMOlrOSlJgH+7IXO5G9ZFqlVlcIXB8iqcjlc0DaezUGnrug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="l/3dd9mN";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fG5L6Dge;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 977E4606A32D
	for <linux-pci@vger.kernel.org>; Tue,  8 Dec 2026 03:47:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 977E4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l/3dd9mN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fG5L6Dge
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDTCK1685059
	for <linux-pci@vger.kernel.org>; Tue, 8 Dec 2026 03:47:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mduwqQXpQj3hq5XtQrtsqo1b8IdjaouPRgvdZB2plhk=; b=l/3dd9mNMv0WA/tI
	CnQPfZ1+ecj+5GmIC7Hy6sNMhX0lZqj/M6+EGoo0ovsjHuhzgVJMT+oLiZjA7Vg0
	7ZWZChM8SzJDYqad8VUvDkIu/UtaZFBFl+tkyKYU5qfMs6yElQaEnvVXiQKtWPol
	Mkzlj0JwYM0RBejPZ+kOhzLlOs0PpTOy1NsjNN8O5K15KqgHRyAX13aEkKqAbOWA
	ONjq393qWl16q4CComwFhgI2/SoUK2Uf8JC0vYxMhvdNv3D4KV8JIArS5w7yIe0h
	qADfbqYci7AOsfHGfQsVBlLfXdXgrrWXcHXJHXLbPKnqsW5w7ISF+ZrVpiBk+8pA
	qO3jcg==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqt43cr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Tue, 08 Dec 2026 03:47:14 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f03a137f6aso39204165ad.3
        for <linux-pci@vger.kernel.org>; Mon, 07 Dec 2026 19:47:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796701634; x=1797306434; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mduwqQXpQj3hq5XtQrtsqo1b8IdjaouPRgvdZB2plhk=;
        b=fG5L6Dgea/ZxVEdTBZQYj9ce8zU3syfZLys7hNDUp4+NoHsaQoj2c4kv8Op+WDePFL
         gWKagbAVxK5VDIT+7nkP8j+vjMt8nA5OphJdV8KYOf2jin0hQL4ZQn8o4EseMcjGZC+X
         7xSV9/fkM00Ivd6nAuK4mUTbdJkXEjwAlhh9hw08e09njdqUEY8xwhP6NEdxUpuCzrwM
         4EV6WpdV7uuTEX4Yjy63KLn995eOjSSuyby2YQAXygSR0yYUp7fJan8G6Ut+ZSKBDa2N
         M4G7lbJ88YWl3lU5bB6TYGkRzafn24Qv894eIRyz9Lfs/XcGzRxki/1xoRl/Z5HpsEfU
         /mgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701634; x=1797306434;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mduwqQXpQj3hq5XtQrtsqo1b8IdjaouPRgvdZB2plhk=;
        b=aNGqhK3GBXzkdpRA1yg4YHa8wKiQCVgovZK28YVDo3eXIYu7+muas6/0Gorshzaft3
         7GPilG9769EsCkAuEMs6PaLv/+F+ZI0wUpRDtwTNVNusVdTW1xOZCAubDo/bVLSoxFGX
         tKVpOC0HvNYc9yjz3D+S/yaI6Q8XSfAG6srV1JWm5gi/MZO1SPNLPe7al+2N3dHKK5ZU
         NaeTtT7ofOgBciccGoz9JxvdcymLQ3evDTm0bQGxTUiHYUD65O/2CQEJztBcLSg9sb9j
         kSkH4UDdBwl/oIRwrFv9IExCU7qD2P/9nqKBPebhGipmnkyNDcTMPUUG0A/moFQwSUSJ
         2Kiw==
X-Forwarded-Encrypted: i=1; AL+hErFiJnenQ/50OnGVE64OCPjSq0eWs3yFj7+Vitcjs0FVnr/GGmU79Vru4b2sTOCBJg8iFDxKJUHb9EE=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5j9pmwzZP5l7AMMOm4/bHwq1kU5hqODXrpC78pGVmnvg/JZh8
	CC0Mt/QdUxC8rA8wQG+9c9GKIldUna96p2nA5B//I0TpgpsP/f2JAHGNLnMKy+H0gwhueSM9psk
	Km+KLIZzaqqmfUocnCLiDYHwcOmm4ALcFdcgTatYj4vlAwcy2htL6FZfKHBlq8HU=
X-Gm-Gg: AZFdTZfMz7RhWIJVnyYqITM6HBuzb3zRQOe3OGwaL3OCaweLZHMLSgFL+837wpxPzik
	8JdXwb/HkWC4j8n2bjZ0VyiZKtA9JFpkv6JYr1bn6SoW1tWQZyr2Abb0DAmh3k2LfoXEC1mlKqz
	2fYIlVNApGuif+qYY0ngmlar2V0GFzpw6hykJvdTmgpy/0EqdHi6/V2Mf65JEOxRFPrK54WPX7U
	hBFvH5drkIymwOxGx5i5/VSD0i2YAgMrrvLB3H+aEy3aZMc43ZhE7lw8IiCCf4De7ciaxn8RmgJ
	30whDOWusvu5P7lcAgnhLNkDfsgJMo6qOUPWQH24FULtqYnygMlPCuw6eDWQkIm5IiYqZUTgNOV
	c9KvNFn7XghDAPTN8ClmGp4CXEJdpMOLYsSRuexZFszhPyCPjmytrQQoH5GDAA6QR8CvJ/o3s0l
	lzTrb5
X-Received: by 2002:a17:903:2304:b0:2f1:95c8:a71c with SMTP id d9443c01a7336-2f1ba12c0b7mr124820395ad.18.1796701633567;
        Mon, 07 Dec 2026 19:47:13 -0800 (PST)
X-Received: by 2002:a17:903:2304:b0:2f1:95c8:a71c with SMTP id d9443c01a7336-2f1ba12c0b7mr124820135ad.18.1796701633015;
        Mon, 07 Dec 2026 19:47:13 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793f321sm58800275ad.46.2026.12.07.19.47.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:47:12 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 09:15:59 +0530
Subject: [PATCH v2 8/9] phy: qcom: usb: Keep the PHY GDSC ON during host
 bus suspend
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
Message-Id: <20261208-usb-pcie-gdsc-suspend-v2-8-9d9ef2e48434@oss.qualcomm.com>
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
        Prashanth K <prashanth.k@oss.qualcomm.com>,
        Ulf Hansson <ulfh@kernel.org>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfXxwt6hcCWl7Dl
 e8BcKFEHvgCmrBqX9QIAEu6iSHc2N0hAmGDQqlV8E3HYpxAXZh97omORKSgp43Rfkwd22LKMuVE
 Uj1BI86FwLQlq8KqPRglGo1RvgOxoeU=
X-Proofpoint-GUID: OS9AXqZ6w0HDPfHjPcyB45aHf-zf_5wr
X-Proofpoint-ORIG-GUID: OS9AXqZ6w0HDPfHjPcyB45aHf-zf_5wr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfX73xFm/aiKeZb
 zAzEMiZmwMkwROYdh4PQHbTPfoK7Io+MYveqIrr+ipqo/GjS28R3B4AQMHETdQz5hQYGxzlNntG
 70ZCU6fUXtzTuGvyFRv/5KOD8PXdJjmzoNjJ4MrWKyqMxWmkVuypt1W9lnb3Kzm7Li4XlegYoG2
 nUDItRT9G5sBCmk757EqSACQ/2e03AjZmWxwS0kNooLpbZaRzREuI0ME/43Cm9F8quu7LvCFMRi
 hkgtWmK+PHQE1WD1G5GYM+9op8Zv+fMHxir95yQmLIGGxzcNAHYhH+Fiy0ewLbyGIq1wsiLiJsr
 uQVRrQG19uHVXYlYIer3tjN9qbTA5S1auqDI0c6SvxdANBEpq1HPKZ7tZ7xIw3++GFBd0a9yTD0
 ucIF9SN2tsHIDKCCFWyOeQywr/48xYFwJPNaofNnbwb/F9wbusJsbqIlV5FsNIiW69IYruXvzBC
 XkLH72fowKXu7LT3gdg==
X-Authority-Analysis: v=2.4 cv=OdoNnRTY c=1 sm=1 tr=0 ts=6b177dc2 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=-5rFW9DF29b7OOe1maEA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015
 spamscore=0 priorityscore=1501 bulkscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080014

From: Prashanth K <prashanth.k@oss.qualcomm.com>

Keep the PHY GDSC ON while the PHY is runtime suspended in host mode,
so that PHY can resume without losing PHY state.  Allow it to turn off
when init_count is zero, or when set_hwmode_dev() isn't supported.
This allows PHY to consume lesser power when nothing is connected.

Signed-off-by: Prashanth K <prashanth.k@oss.qualcomm.com>
Reviewed-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-usb.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-usb.c b/drivers/phy/qualcomm/phy-qcom-qmp-usb.c
index 6d4a472fedfe8da91fcb0ba4ff4bbab590c0effd..577410515cebca6bbaa633926e490d839f218fde 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-usb.c
@@ -15,6 +15,7 @@
 #include <linux/of_address.h>
 #include <linux/phy/phy.h>
 #include <linux/platform_device.h>
+#include <linux/pm_domain.h>
 #include <linux/regulator/consumer.h>
 #include <linux/reset.h>
 #include <linux/slab.h>
@@ -1506,6 +1507,9 @@ struct qmp_phy_cfg {
 
 	/* Offset from PCS to PCS_USB region */
 	unsigned int pcs_usb_offset;
+
+	/* true, if GDSC must stay enabled while this PHY is in use across suspend */
+	bool toggle_gdsc;
 };
 
 struct qmp_usb {
@@ -1956,6 +1960,7 @@ static const struct qmp_phy_cfg glymur_usb3_uniphy_cfg = {
 	.vreg_list		= qmp_phy_vreg_l,
 	.num_vregs		= ARRAY_SIZE(qmp_phy_vreg_l),
 	.regs			= qmp_v7_usb3phy_regs_layout,
+	.toggle_gdsc		= true,
 };
 
 static int qmp_usb_serdes_init(struct qmp_usb *qmp)
@@ -2197,14 +2202,24 @@ static void qmp_usb_disable_autonomous_mode(struct qmp_usb *qmp)
 static int __maybe_unused qmp_usb_runtime_suspend(struct device *dev)
 {
 	struct qmp_usb *qmp = dev_get_drvdata(dev);
+	const struct qmp_phy_cfg *cfg = qmp->cfg;
 
 	dev_vdbg(dev, "Suspending QMP phy, mode:%d\n", qmp->mode);
 
+	dev_pm_genpd_set_hwmode(dev, false);
+
 	if (!qmp->phy_initialized) {
 		dev_vdbg(dev, "PHY not initialized, bailing out\n");
 		return 0;
 	}
 
+	/*
+	 * Keep the PHY GDSC ON during suspend, so that phy can resume
+	 * without losing its state after host mode bus suspend.
+	 */
+	if (cfg->toggle_gdsc)
+		dev_pm_genpd_set_hwmode(dev, true);
+
 	qmp_usb_enable_autonomous_mode(qmp);
 
 	clk_disable_unprepare(qmp->pipe_clk);

-- 
2.56.1

