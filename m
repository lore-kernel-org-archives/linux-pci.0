Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796192053;
	b=OEeud7g+FzC7ZxkchMwoyWsUY3lGawF7ZqqfCRXGppzVN/HMsKXU6I/aWPY/bw/PDRP3
	 IXT/8ttGfj/JGiyYiVh53owIXVwOr093ceqitsAl+vB7/pMMyj3eY48BO6Bc1CIXKvoxZ
	 LG1nHuW5yveq7pQS8bNk2HR3wsHxk+cRUnLPD1inNkMtK+MFyQKzk0EvxTzDzZlldjYwD
	 l+eiGKoDOCOpI5NOeOS9uxejHVqaCSeddu1zHG17cAprXcy9nTepJw9MsTaQGCtN0O9JE
	 Z1H4wYsQ7tBqlunEHZ03zKYaG0Ftzv4T3mBVQMOj5qvPRRpRZrVDBBfvrjC3CrvQXeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796192053;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=StxgIAySEE/P+PM1k81DkpJbuh5gwMOOd5HdVKou7rU=;
	b=2bXQFALEu7/4Rk48kO6nEgmytIPRn8RhfKrPPCk0YIrxIw/xU4NDHcILwAawPxg3fX+j
	 kYLkB0wp3uuhcb4Cq9uv5HLDbsLCfhGKO+6FM9yoYvxp/DXmbM1T+cdbVs4muAl6dIYcT
	 cZXZEwXGoLeV1iogoOmYEFvapFvz3CXddTsqG4/fJCKnwBdqOY8vVAkP+HDKz56ODpE5A
	 p+xn98kT1BUqjYfdECKlwavsAUZ8Ti2SUIiPQyAj5J3qcHUkPg4bT+d5eWavM62AAqbvo
	 rqTaBVjHnO1fcWpbUL/K4y19iQKRDc2OPZ/4QSdk2JK6ArymUUqZIlCxk30ygIfKi6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HpJdI7KG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B+bLnf3+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2C60606A32D
	for <linux-pci@vger.kernel.org>; Wed,  2 Dec 2026 06:14:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2C60606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HpJdI7KG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B+bLnf3+
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B22u6h63048642
	for <linux-pci@vger.kernel.org>; Wed, 2 Dec 2026 06:14:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=StxgIAySEE/P+PM1k81Dkp
	Jbuh5gwMOOd5HdVKou7rU=; b=HpJdI7KG5I34yW1+cNbaf8vbzPBAlPA0vP2lEn
	bOCu8SvwMMYkKmXvMMpB6KD8gnX3JRISNqzEfySfY0xl4drDpCqNMHdjSKo6EiFu
	Z4i9M1V10dobvBNxpoZM+OEzcM5+wDY2iKnCjO5XxgC5rw9bUJTrBEfYKIyRDQQa
	S3jHDutxu9BRVjafs8wWgouQiu1KuBQ8jo3QgM7N6oAByBMbm4kTVK68IkuR2Ou+
	xHfNiLMcPpR2NJLPdLKZTki5XX0mphWU45N75YbtO3Juw6a83hP2Z6ilLi6WRaGD
	XPbOrhdEmQhCOyJSe0qPZ5+VvVpbSJqadELnfk8S9DGANjVQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja3aj2dqv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Wed, 02 Dec 2026 06:14:11 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3847a8f4e77so1707001eec.1
        for <linux-pci@vger.kernel.org>; Tue, 01 Dec 2026 22:14:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796192051; x=1796796851; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=StxgIAySEE/P+PM1k81DkpJbuh5gwMOOd5HdVKou7rU=;
        b=B+bLnf3+iecRDgAgEz8KEB01EvU24CS+2BZgKEbz+4pxarYbxZzghDfgL252unY7od
         7alAVFaEDbk+tISZebzhktmtFaAZvmFN4Y7JsvIrhKXHh5YE8zeUgzrbIyB7+VtWEL4i
         PBvyfRYSKohbtLhkO6jPxIwY8DBRCViIwgOT8Wzosn3JvS1OADRXC//iREKkf5u0eggc
         iOFTbupnkDDc7New7PB3W/bdb2/JTKfrULQj0qI6mVagtnvhLHOMRy9CYFgGK7mxZXWu
         8CDoIKoUDfkxaWJjfB+kal/5IfgMbaeizsUY6DnViKIdxLQJzwnMfSTGWSTKciAO1xx0
         etXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796192051; x=1796796851;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=StxgIAySEE/P+PM1k81DkpJbuh5gwMOOd5HdVKou7rU=;
        b=iGR1y7cj0Xta3JKJq2ZTklfxOg2YqlbFdYq2OgzhdJgnVjtsx3vGj20nGBBKzLE8VZ
         bKNqOuyB2efgOpa+I1NTDTHim0HbSX9LQ0aL9JqWdXSjtAHmJb1RMgH/nhhIRFgWnEmu
         n7me+VqvpEKijbO0N9jhZbK0/rikF0cRi5m4s8Hv9K1et9E1pIlZv6xtFek5APkg7zL/
         jgjWttEu8s0rE7nCfC0zHsYZXI++ZGVwfJGeyhIREwzxEi2TR6CWo0gw28RkwN+yn5SS
         uXr4f4rWGts9xGZkKbHFa91fIkXX+TwPZfjALKInbEAEjzZ2bizH8jwHekNhKkypGyMG
         pr5g==
X-Forwarded-Encrypted: i=1; AL+hErHjeuKUD7vk5rZMkjALUvacZ9i6lqlF8tArobqNXDr780m9kXVYNwTvnqVTe5F7xsKPLanXDDCI3uw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9BJoKsW+Kej3tk3LyoqnwwIzsDOw+JcnuMylNV7SxjG9MO+prm
	ZfRfMS93eUGBlR/QK5vAAb5JopK2ktXsXuTKxnmL6cFDIwFZgdiftpHCB+lGUJ2+6vPV97Jr2dm
	094iPo9cOJkJSlr+rStNEaUhcmrdkU0Hf75fisMtJgRw1kJpdmhZVyC3k1dbFGmw=
X-Gm-Gg: AZFdTZcpNIjUQYHkCXs+6tyUqJk/IZ7gpTo6P6WIruzYIfb6qCDI2+697AIZfrIRLh6
	M2LgZsglOt/Tq1zorZu12tWNGziQHUqBgMn0ZyiX8hGAAmaTuJu3nLNBHLThhjHoAXimqFh8PKR
	iFV+laLO5swVg8eHHYx7DIQQDVvy+B2BUL5LAtmISzPkRIGXjx06LwNmaI6ZmL9ShunB3t0JvXA
	3QrduCa6JiQEl1dLOmpmK3KLPcDANkUBzA84QWBrueWkXqzysmBAVSFmKjm605VuAMsr1hHfxxq
	Xs0F7qBvgdZZ76rB7tYh70agM4uN5LB4mYuIHUb+E+IOrcZx8P61irOc3G5vtYEZ9fCuuW0KDQm
	WZQo9X3uRUwto/0gGQ9OViRZ0WBCFNXtnTGh9KomHxIp1+9qED83VM28JescRpIhlOY+nRYCn
X-Received: by 2002:a05:7300:6025:b0:384:cea9:a109 with SMTP id 5a478bee46e88-3856925debfmr60678379eec.0.1796192051125;
        Tue, 01 Dec 2026 22:14:11 -0800 (PST)
X-Received: by 2002:a05:7300:6025:b0:384:cea9:a109 with SMTP id 5a478bee46e88-3856925debfmr60678353eec.0.1796192050606;
        Tue, 01 Dec 2026 22:14:10 -0800 (PST)
Received: from hu-weiden-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567cafec4sm127308756eec.26.2026.12.01.22.14.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:14:10 -0800 (PST)
From: Wei Deng <wei.deng@oss.qualcomm.com>
Subject: [PATCH 0/3] Bluetooth: qca: Add QCC2072 support over the M.2
 auxiliary driver
Date: Wed, 02 Dec 2026 11:44:02 +0530
Message-Id: <20261202-b4-qcc2072-aux-v1-0-9e43386e5417@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIACu3D2sC/12OzWrDMBAGX8Xo3A2Sav351PcoOaxXq1a0jmPJT
 gMh7x7FufXywSzsMDdRuWSuYuhuovAl1zyfGqi3TtA3nr4YcmwstNRWtYGxh4VIS6cBtys4E60
 J6MlbK9rTuXDK1134eXxx4WVr3vV1FCNWBpqnKa9D51ChQzMiKpbJ91Ea6xOFEHqtmF2kkQiTE
 f9UMHGtuNcN3d6m3iWcKcPUElco/DeXH7hokBC0ToTR++Ddx1zrYdnw9xlwaCOO9/sD/6b52AU
 BAAA=
X-Change-ID: 20261202-b4-qcc2072-aux-75d659a8c866
To: Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-bluetooth@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pci@vger.kernel.org,
        linux-pm@vger.kernel.org, quic_chezhou@quicinc.com,
        cheng.jiang@oss.qualcomm.com, shuai.zhang@oss.qualcomm.com,
        jinwang.li@oss.qualcomm.com, xiuzhuo.shang@oss.qualcomm.com,
        mengshi.wu@oss.qualcomm.com,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Rahul Samana <rahul.samana@oss.qualcomm.com>,
        Yepuri Siddu <yepuri.siddu@oss.qualcomm.com>,
        Vivek Sahu <vivek.sahu@oss.qualcomm.com>,
        Wei Deng <wei.deng@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Authority-Analysis: v=2.4 cv=Y7xtIReN c=1 sm=1 tr=0 ts=6b0fb733 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=Q4ADRHCt9l04Z3JgEkEA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: fYYRcUjGyor_22pys_WhIju8kH4BlkS7
X-Proofpoint-ORIG-GUID: fYYRcUjGyor_22pys_WhIju8kH4BlkS7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX31wFPmarUvr9
 YXvhplTTY9tqYUcASuL2H5kWhZ1cSbkuo0lMyCAKV3J+gQTNlxWGDLtUtuBdCfZgl0lO6X/KkVh
 YLeSKX1qPZBiHIDrn32NeNJOs1NGSZ8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX0G2iy9dhQD4d
 GrlX2PabD3trhwYagapjS+wpi0RyR+JWEi/Im0l+Tg1ia/X0WT01p4KNM6472mqGx9OBZmU5RSb
 VsAxLwSElkG78yg5FSBiEYu0EwIW3m1Y5YQ8SavB38dbHmD1WrBDQde9y0l69fBaCYtxIuPNGea
 RIzDD0cm3E84DziDottUcZdzJjghtXED2zqXQGwgHRBJXaCykdzaBL15+UPUtewp9ckhPtCA3Bv
 EEndbiUr+6G5VsWV64EZW4kitRHq6k4GNFsHX52n5FhKIx9D4gPFi7feOd9UagTcI5pz2Losj7f
 OeA4H06YIID7NpCidfRWvlIPMbbdo7Kcgy+0P3fpXM3ahtv3/31PdREOTH0hcWvTLp2ALa7FxEg
 JGJ/rGH/zJuBgLgTeNmDx5ENeatG3fplUzdHUBDCuPimnBDCNVaU96DBuVJ2E+b5KFy/bi7L8CA
 OY+kKYvyRGf7yUuO7Ug==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 malwarescore=0 clxscore=1015 spamscore=0
 phishscore=0 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020024

The QCC2072 combo module is attached over PCIe and exposes Bluetooth over
UART. Like the other M.2 modules handled by the power sequencing driver, it
is not described in firmware and is discovered at runtime over PCIe.

This series adds QCC2072 on top of Manivannan's rework that instantiates
the M.2 Bluetooth interface as an auxiliary device, instead of creating a
devicetree node at runtime [1]. Since no devicetree node is involved any
more, there is no qcom,qcc2072-bt binding or compatible. Patch 2 uses a
plain auxiliary device name as the PCI ID driver data, and patch 3 matches
it in the hci_qca auxiliary driver.

Patch 1 adds the QCC2072 firmware naming (ORN) and the NVM + BCS
calibration handling in btqca, and routes QCC2072 through the same setup
paths in hci_qca as the other recent Qualcomm controllers.
Patch 2 adds the QCC2072 PCI ID to the M.2 power sequencer.
Patch 3 adds the QCC2072 auxiliary device ID to the hci_qca auxiliary driver.

History
=======

This series continues the QCC2072 enablement work previously posted by
Vivek Sahu and Yepuri Siddu.

Vivek posted the initial QCC2072 binding and driver support up to v5 [2].
Siddu later posted the RB3 Gen 2 Industrial BT-over-UART use case with
QCC2072 driver additions and NVM + BCS calibration handling (the first
of four patches is [3]). Rahul Samana carried that work forward in two
versions [5][4], based on creating the Bluetooth devicetree node at runtime
from the power sequencing driver.

In that thread Krzysztof objected to the qcom,qcc2072-bt compatible, since
a node created from driver code cannot be validated against a binding [6].
The same concern led to the revert of the QCC2072 PCI ID that had been
applied from Krishna Chaitanya Chundru's Eliza EVK series [7].

With the auxiliary device approach the name stored in the PCI ID table is
internal to the kernel and is not a devicetree compatible, so neither the
binding nor a devicetree change is needed. Compared to Rahul's v2, this
series therefore drops the binding and keeps only the driver changes, with
the QCC2072 case labels kept sorted as requested by Dmitry [4]. The
RB3 Gen 2 Industrial DTS patches from that version do not depend on how the
driver is matched and will be posted separately to the Qualcomm DTS tree.

Dependency
==========

This series applies on top of bluetooth-next/master and depends on
Manivannan's v2 series [1], which is not merged yet.

Testing
=======

Tested on lemans-evk with a QCC2072 M.2 module over UART, on top of
Manivannan's v2 series. The controller loads the ORN firmware (rampatch,
NVM and BCS calibration), hci0 is created and Bluetooth powers on and off
repeatedly.

[1] https://lore.kernel.org/r/20261130-pci-m2-bt-rework-v2-0-922fcad88987@oss.qualcomm.com
[2] https://lore.kernel.org/all/20260218114955.3970974-1-vivek.sahu@oss.qualcomm.com/
[3] https://lore.kernel.org/all/20260529175342.3363935-1-yepuri.siddu@oss.qualcomm.com/
[4] https://lore.kernel.org/all/20260727-rb3-industrial-bt-uart-v2-0-2d100f30e202@oss.qualcomm.com/
[5] https://lore.kernel.org/all/20260723-rb3-industrial-bt-uart-v1-0-3c8e580c09d1@oss.qualcomm.com/
[6] https://lore.kernel.org/all/9cc5af16-d95e-4f10-8b4a-5e29c136079c@kernel.org/
[7] https://lore.kernel.org/all/20260703-eliza_evk-v1-3-7624440bd76d@oss.qualcomm.com/

Signed-off-by: Wei Deng <wei.deng@oss.qualcomm.com>
---
Krishna Chaitanya Chundru (1):
      power: sequencing: pcie-m2: Add QCC2072 BT PCI device ID

Vivek Sahu (1):
      Bluetooth: qca: add QCC2072 support

Wei Deng (1):
      Bluetooth: hci_qca: Add QCC2072 to the PCIe M.2 auxiliary driver

 drivers/bluetooth/btqca.c                 | 72 ++++++++++++++++++++++++++++++-
 drivers/bluetooth/btqca.h                 |  2 +
 drivers/bluetooth/hci_qca.c               | 22 ++++++++++
 drivers/power/sequencing/pwrseq-pcie-m2.c |  2 +
 4 files changed, 97 insertions(+), 1 deletion(-)
---
base-commit: 7a1a7a5baa1e0f84d0568fc999421ee7dcbccaf5
change-id: 20261202-b4-qcc2072-aux-75d659a8c866

Best regards,
-- 
Wei Deng <wei.deng@oss.qualcomm.com>

