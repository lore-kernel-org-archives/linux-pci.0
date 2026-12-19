Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797646583;
	b=tI2eDDLw+5gBCD+zPN1l/GCQSVZSGwk5vTUa2GgrJk3cmSljNDoiR1Ys69xNXGR5FK1b
	 ob0yOg/oE7JkgvPWD5MhcfmRI8yJ5cFrSkatEWF3BpCzOpAKLYIUDAdMXVPKja7JQ0KfK
	 PaXsDxkOTc8wNBrj8eOW0eyJSPOYyNQFI+M3c5dL/WUWTlrc8lRLF5qShmEGdYsD8PPQQ
	 nD1tnGTlU4Gdmc0YVLNbFVfDbag5/DkgUMrVmv1jp8D20gxUBqWH6BClqqiFaA7wSO/Af
	 S2GW7zzSSMOcwPW34tuYpZW/a1ZypUR0wRCzZzn+WeurETXlL/7xBxKl2EiJQDZ2rJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797646583;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=jCaAEWpa9Bbb5U6+SEXtfNCh35YaUQ1vepNJh69KEyE=;
	b=reXv5slvtrDUP/TboEhhnA1AsGSiw+CTBQFONq54BNDauynpEmRKkiMQgLhL3wssGWrx
	 IjQElQugdEZzsPDur6pipgyu+S36uGQBk8iP2q67dQ8e5PIgTsnrqLEvVp/8LYz/Nn3GR
	 0Gg6VfqDzG5J2+532WPKeswCQv4AA8I4/Fa9uksEw8dH2//JqX4y1UX9auBQ5Qf0/6NSp
	 LlNt1z+h1gosgJB+E1VzaRT4sXow43EK1xgJmVQY2noTb7m2MQ+8Ww0t9tEwKqnFc/p6J
	 b0dBlD7OIapz7eQyW+V+ifGTJYizUUlGyKyux6CdUEK4dCnn5LeUrbxF5HEHZW6HhJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pyNHcRoj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Gj58RUVa;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82677606A331
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 02:16:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82677606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pyNHcRoj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Gj58RUVa
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINS7Wf2674498
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 02:16:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=jCaAEWpa9Bbb5U6+SEXtfN
	Ch35YaUQ1vepNJh69KEyE=; b=pyNHcRojSL1zeeMQ7U0X6QZASmOYiSgPtwRnyt
	CROJzT+QNqPr37f+OFkZxlD0NqwiMMI00x27h/GRHT4G3MW0lv2HWUaJGAKTpdUb
	pp5gg7Z9FtgNW0AXLUMtK8Jwqb3m8gPQbLFfPnU9hba3NLnrKuTUcUKrg+MmXNrF
	JYlyLDtwHsrtyXho3tcSIhSzA8ErJDQjk9lKDb1wHtX/lCec5W1yBD3ioE5lpWcZ
	yCsWHzAHcV+iZtqDhmK+tM3YvbTZv0vwFy7mekQzZivnRs8DJBmuDzHwVrFO4LuS
	lDA0zcgRfKdCNMtrJjJLEXAAj4ed+iHWhBhv6YnKKjXBnyng==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn7ve1vsd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 02:16:21 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f5574bcc63so22209475ad.0
        for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 18:16:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797646580; x=1798251380; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jCaAEWpa9Bbb5U6+SEXtfNCh35YaUQ1vepNJh69KEyE=;
        b=Gj58RUVaCtR5iZp5rG/lbt2SHWdhKQqev6gjOpKwgfRFeIRQczTJkWCC6QGeYF3qt6
         D6+Q/JbfH4GoFagwHxf6dWtHdIfAG05jusYJW82W2bTRq+lAgSIurmVJtOd2x1VMmLwS
         +FV4pBnQWVI3QXexhVX6l3EZKOd9dtvBAzGUciIkGZ721iENhE8ulZqnhm/mGoyXmZsS
         hTClejRggo3I/PqOGppJjJikWQwebw6viLC8OGk2K6PrPrevnomrCqNT051PwKNouqhZ
         eidcLpxi/I6CVt6XsqO4IK6NFU54bfsSDxQbp475Uqd4Rr1/zQfBGhQzrA4HHASZ775O
         FAzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797646580; x=1798251380;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jCaAEWpa9Bbb5U6+SEXtfNCh35YaUQ1vepNJh69KEyE=;
        b=nkeVsDr1OHhz7jAkRpeoPg5pYOEWS7f6fOJxfYX0W5GCGy/m/3F9rq8Z08NFefy4d9
         kaKLyCydUtILQkOWNjLBr+YwpT+eMJAqJCzKT3R1Fu0avet69PmjJZrMQJn31AULvbwV
         bf5L5erkDDsxVNLPlUxBJHrM2HFTpidbPi1i56AM0O0e33ikLWK9yRAxWUxLfBTfBj0i
         6MdusnDhsnndxKPpRPtukpIQ1yLZ9OHYpgOJYhiDrfIS+MPjneQ9roSSUGw6/qlBSO91
         MACGSlmy3g1m1BYphjQOmL2leFROD2TbAYnpbEAgGlULaQuNlrnKPNZXSz9Db0RaVTE3
         ljpQ==
X-Gm-Message-State: AB4q+uEprB00a38EoAEAyvhsQQ391XSAP4YDPueqvy+0u5Z2EhivbU/z
	2m8gWH3b400UQn7C47z4x9HLp2OTM98bPt4JRIMcL86j/eiOj3DowgXntdX3zovRcjjhrxY7QHP
	wDKyjJpLCsctq4GAFlO1w2yozozZRrQeqagwwWjoqXjdWIOmfroqkAlCCfu+urb0=
X-Gm-Gg: AZFdTZe89TYKJCTECyltMD8cPThDTTCFCO0fim3hd0e2VmpNkWB7P2QZhPJCQOV4PSB
	zht44Oj8bEdMW2yXNcvvjNrN5E/qdiWlRAkYomadRcOBU3dKzoUa4144FCvBXJCiBfsN/W33fXC
	BA/5MBvr3ddNviCCXAMeyqyLCTsSo1CARjq+pC077pJm42CMRHTGzJbE2RlkoYN1512a1Jya+oe
	SAsXrlAoBr3MTj9FI+KQsStVmnqbHkvrfVBt8+CWTVgYmoAvrpoXtuHQqLrlioV7/7thisJkLub
	JdgZTqb1SEoG5pSpI7RTqWfQGVPEHbY+3P5wcTmA03oJfPG/DQQOn8Cw+kcOpnijE3NijzCtJKy
	z4lqYHaWaqZJbTDPwb1ehU82asLklZw80oU8QB9wAtbdAbHrGLbD+gX7ld/eZBki8kaFeJLAw+f
	fOwFl+Anqt46ohVETGDns=
X-Received: by 2002:a17:902:ce09:b0:2ef:e28e:8f17 with SMTP id d9443c01a7336-2f590f2f42bmr1597595ad.49.1797646580060;
        Fri, 18 Dec 2026 18:16:20 -0800 (PST)
X-Received: by 2002:a17:902:ce09:b0:2ef:e28e:8f17 with SMTP id d9443c01a7336-2f590f2f42bmr1597315ad.49.1797646579540;
        Fri, 18 Dec 2026 18:16:19 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21241csm2168285ad.20.2026.12.18.18.16.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:16:18 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Subject: [PATCH v7 0/8] bus: mhi: host: Add support for mhi bus bw
Date: Sat, 19 Dec 2026 07:45:56 +0530
Message-Id: <20261219-bwscale-v7-0-060f9fa00d66@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAN7oJWsC/21QS27DIBC9SsS6YxkwYGeVe0RVBXic0PoXsGmjy
 HcvdqKoUrMZ6Wneb+ZGAnqHgex3N+IxuuCGPgH1tiP2rPsTgqsTJixnMi8pB/MdrG4RCs5VlQs
 tqRYksUePjfvZnI7vdxxm84l2WuUPhsfLnCKmO410GILeIva7LUDlJYzWgQ5jB8kOIoccpKkVK
 wRVhcTDF/oe22zwp9Xzn0NBKUzBfkwura69hciAgmyYaBSrSmX4YQghu8y6tUPXZWmQte7ZhWn
 w1+0PUWztHidXz5OjWMvUqFWlSmm4em0V5VNO6V+5TPJKV1pR0VhTyBfyZVl+AYssl4yTAQAA
X-Change-ID: 20260813-bwscale-4337905a61a5
To: Bjorn Helgaas <bhelgaas@google.com>,
        =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Jingoo Han <jingoohan1@gmail.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Rob Herring <robh@kernel.org>, Jeff Johnson <jjohnson@kernel.org>,
        Bartosz Golaszewski <brgl@bgdev.pl>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Manivannan Sadhasivam <mani@kernel.org>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>
Cc: linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, mhi@lists.linux.dev,
        linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        ath12k@lists.infradead.org, qiang.yu@oss.qualcomm.com,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Val Packett <val@packett.cool>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
        "Yu Zhang(Yuriy)" <yu.zhang@oss.qualcomm.com>,
        Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797646572; l=8941;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=NtuZgFQlRPl6hy5hGNO7QYH05/6AsfxCNLk58623PKM=;
 b=oSU7NmD2EspdSY7px7CxHenc0f65BvKD8BhhMScg34uNyNQ37r45BBX9sHhTq0UPq6tTbszPL
 ZqP02wUAmDaB5HkGF7rkLu70o3m1wmnxvUe10ibfchIInmPbK2X6lEo
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Authority-Analysis: v=2.4 cv=GoHXaU1C c=1 sm=1 tr=0 ts=6b25e8f5 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=bC-a23v3AAAA:8 a=1XWaLZrsAAAA:8
 a=QyXUC8HyAAAA:8 a=pGLkceISAAAA:8 a=KKAkSRfTAAAA:8 a=NufY4J3AAAAA:8
 a=JfrnYn6hAAAA:8 a=oSm90M4pHhn_kxORmmIA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22 a=FO4_E8m0qiDe52t0p3_H:22 a=cvBusfyB2V15izCimMoJ:22
 a=TPcZfFuj8SYsoCJAFAiX:22 a=1CNFftbPRP8L7MoqJWF3:22
X-Proofpoint-GUID: R7ERoDuPrwb5MmzHNIm7GaZk0AjHrPxZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfX0xqO/NM5PozK
 cY64NxVZQ1tpccbo58ijeK4mLoZqcLBZ6MDl7Pbn3+13MccYzLe70Qt5pmz2R1wDLAQwSpXSQ/j
 2+2Xkkz61SB96olQHUTHqRsX+lU3RzEUEIDjxoh3qwfzpXxnliHH7iqxxOIBw8O5ZUIdqXn+jY3
 3hhbppMAVzmebnUrZI//e8IFHAM1n6dxts/mxIyo/4MuJd0cWEoohTGSNYm0QzxMWMfakhO0ZPN
 X/M09wW58/bpCSUrgMdtJoJJewsCV7PIAxlemDEsA0rYhtFObiYU4xggcpzI2GcG0PI0/pM6sGp
 Z10iryJJXXjo2RTuPaHINZ13zzV0QDCpMt1Af8pitBCa3whv7G0JUpU21v6vlO2hIG9VUVBQ9hE
 xq+BadpffUIRTw05I6Z8RwNUzNvdM3cPv4Iu7Ax3FJWn2l+ENpfFA4XOQPb9rkMsvB9h8S01pcT
 9MZZaol9iADLPA+wnsw==
X-Proofpoint-ORIG-GUID: R7ERoDuPrwb5MmzHNIm7GaZk0AjHrPxZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfX4YnXlB3gyAag
 qQupqmCCLrIfzn0ZR5pcGDYL+4QpnJaHUN6t+cKCs0aRPkXVLzOTL58si36hK+leRA44Bwoo21N
 +MiBg9Wx0gDwkmo2RYXrmq0Ibl5JSH8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 spamscore=0 clxscore=1015 adultscore=0 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190008

As per MHI spec sec 14, MHI supports bandwidth scaling to reduce power
consumption. MHI bandwidth scaling is advertised in devices that contain
the bandwidth scaling capability registers. If enabled, the device
aggregates bandwidth requirements and sends them to the host in the form
of an event. After the host performs the bandwidth switch, it sends an
acknowledgment by ringing a doorbell.

if the host supports bandwidth scaling events, then it must set
BW_CFG.ENABLED bit, set BW_CFG.DB_CHAN_ID to the channel ID to the
doorbell that will be used by the host to communicate the bandwidth
scaling status and BW_CFG.ER_INDEX to the index for the event ring
to which the device should send bandwidth scaling request in the
bandwidth scaling capability register.

As part of mmio init check if the bw scale capability is present or not,
if present advertise host supports bw scale by setting all the required
fields.

MHI layer will only forward the bw scaling request to the controller
driver, it is responsibility of the controller driver to do actual bw
scaling and then pass status to the MHI. MHI will response back to the
device based up on the status of the bw scale received.

The doorbell used to acknowledge bw scale requests is taken from a new
doorbell field in mhi_event_config.

Use workqueue & mutex for the bw scale events as the pci_set_target_speed()
which will called by the mhi controller driver can sleep.

This series depends on the PCI/ASPM patches[1] that are not merged yet. They
provide pci_force_enable_link_state() and the related ASPM helpers that are
used to restore ASPM after link retraining. The "Always disable ASPM when
driver requests it" patch from that series is already merged.

This series also depends on the mhi read capability patch[2], this patch
is not merged as there is no user to use it, we can apply it along with
this series.

To: Bjorn Helgaas <bhelgaas@google.com>
To: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
To: Jingoo Han <jingoohan1@gmail.com>
To: Manivannan Sadhasivam <manivannan.sadhasivam@linaro.org>
To: Lorenzo Pieralisi <lpieralisi@kernel.org>
To: Krzysztof Wilczyński <kw@linux.com>
To: Rob Herring <robh@kernel.org>
To: Jeff Johnson <jjohnson@kernel.org>
To: Bartosz Golaszewski <brgl@bgdev.pl>
To: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
Cc: linux-pci@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org
Cc: mhi@lists.linux.dev
Cc: linux-wireless@vger.kernel.org
Cc: ath11k@lists.infradead.org
Cc: ath12k@lists.infradead.org
Cc: qiang.yu@oss.qualcomm.com

Link [1]: https://lore.kernel.org/all/20260708-pci-aspm-fix-v3-0-6bd72451746e@kernel.org/
Link [2]: https://lore.kernel.org/all/20260411-tsc_timesync-v2-1-6f25f72987b3@oss.qualcomm.com/#t

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
Changes in v7:
- Split the ASPM disable/restore around link retraining out of the OPP
  patch into its own patch, and describe it as a controller erratum
  (Bjorn)
- Fix typo in the disable_aspm_for_retrain comment (Bjorn)
- Wrap pci_lnkctl2_bus_speed() kernel-doc to 80 columns and fix the TLS
  range (Bjorn)
- ath12k: incorporate changes from Yu Zhang to enable the PCIe generation
  switching capability for WCN7850, to complete MHI bandwidth scaling
- Link to v6: https://patch.msgid.link/20261119-bwscale-v6-0-9a9a715fcb46@oss.qualcomm.com

Changes in v6:
- Restore ASPM after link retraining with pci_force_enable_link_state(),
  as a plain enable does not re-enable states disabled by
  pci_disable_link_state() (Val)
- Include link width in the OPP lookup: key is now (per-lane rate * width,
  LNKCTL2 target link speed).
- Fix pcie_set_target_speed() using a stale list cursor as the downstream
  device when the bus has no function 0.
- Use the unlocked ASPM helpers, as callers do not hold pci_bus_sem.
- Move the BW scale doorbell into mhi_event_config and drop the
  get_misc_doorbell() callback (Mani)
- Add MHI bandwidth scaling support for ath12k (WCN7850).
- Couple of nits (Mani).
- Link to v5: https://patch.msgid.link/20260819-bwscale-v5-0-6dea79786b37@oss.qualcomm.com

Changes in v5:
- remove pre/post_link_speed_change (Bjorn)
- Use opp directly in pci directly to scale bw votes (Mani).
- Use disable aspm on link retrain field in host bridge (Mani).
- In case bw scale failure, remove workqueue etc (Mani).
- couple of nits in mhi & pci (Mani).
- Link to v4: https://lore.kernel.org/r/20250609-mhi_bw_up-v4-0-3faa8fe92b05@qti.qualcomm.com

Changes in v4:
- Remove leftover type case, change the function names to pre/post_link_speed_change(Ilpo Järvinen)
- Add check's for capability read and convert le32 to cpu (Jeffrey Hugo)
- Add macros for GENMASK & BIT() (Ilpo Järvinen)
- Link to v3: https://lore.kernel.org/r/20250519-mhi_bw_up-v3-0-3acd4a17bbb5@oss.qualcomm.com

Changes in v3:
- Move update speed logic to pwrctrl driver (Mani)
- Move pre_bus_bw & post_bus_bw to bridge as these are bridge driver specific ops,
it feels to me we need to add these in the host bridge driver similar to recently
added one reset_slot.
- Remove dwc level wrapper (Mani)
- Enable ASPM only if they are enabled already (Mani)
- Change the name of mhi_get_capability_offset to mhi_find_capability() (Bjorn)
- Fix comments in the code, subjects etc (Mani & Bjorn)
- Link to v2: https://lore.kernel.org/r/20250313-mhi_bw_up-v2-0-869ca32170bf@oss.qualcomm.com

Changes in v2:
- Update the comments.
- Split the icc bw patch as sepertate one (Bjorn)
- update the aspm disablement comment (Bjorn)
- Use FIELD_GET & FIELD_PREP instead of hard macros and couple of nits
  suggested by (Ilpo Järvinen)
- Create a new function to change lnkcntrl2speed to enum pci_bus_speed (Jeff)
- Link to v1: https://lore.kernel.org/r/20250217-mhi_bw_up-v1-0-9bad1e42bdb1@oss.qualcomm.com

---
Krishna Chaitanya Chundru (6):
      PCI/bwctrl: Set host bridge OPP around link retraining
      PCI/bwctrl: Disable ASPM around link retraining on affected host bridges
      PCI: Export pci_set_target_speed()
      PCI: Add pci_lnkctl2_bus_speed() to convert lnkctl2speed to pci_bus_speed
      bus: mhi: host: Add support for Bandwidth scale
      PCI: qcom: Enable ASPM disabling during link retraining

Miaoqing Pan (1):
      wifi: ath11k: Add support for MHI bandwidth scaling

Yu Zhang(Yuriy) (1):
      wifi: ath12k: Add support for MHI bandwidth scaling

 drivers/bus/mhi/common.h                    |  13 ++++
 drivers/bus/mhi/host/init.c                 |  90 +++++++++++++++++++++-
 drivers/bus/mhi/host/internal.h             |   7 +-
 drivers/bus/mhi/host/main.c                 | 114 +++++++++++++++++++++++++++-
 drivers/bus/mhi/host/pm.c                   |  10 ++-
 drivers/bus/mhi/host/trace.h                |   7 ++
 drivers/net/wireless/ath/ath11k/mhi.c       |  29 +++++++
 drivers/net/wireless/ath/ath12k/hw.h        |   1 +
 drivers/net/wireless/ath/ath12k/mhi.c       |  16 ++++
 drivers/net/wireless/ath/ath12k/mhi.h       |   2 +
 drivers/net/wireless/ath/ath12k/wifi7/hw.c  |   1 +
 drivers/net/wireless/ath/ath12k/wifi7/mhi.c |  12 +++
 drivers/net/wireless/ath/ath12k/wmi.c       |   3 +
 drivers/net/wireless/ath/ath12k/wmi.h       |   1 +
 drivers/pci/controller/dwc/pcie-qcom.c      |   2 +
 drivers/pci/pci.c                           |  16 ++++
 drivers/pci/pcie/bwctrl.c                   |  66 +++++++++++++++-
 include/linux/mhi.h                         |  11 +++
 include/linux/pci.h                         |   2 +
 19 files changed, 395 insertions(+), 8 deletions(-)
---
base-commit: d270647637bdd5c3b0f1a145f17127483f075b09
change-id: 20260813-bwscale-4337905a61a5
prerequisite-message-id: 20260708-pci-aspm-fix-v3-0-6bd72451746e@kernel.org
prerequisite-patch-id: 88006da4a3c4d94facb6ff3cb8e47269fb3e5636
prerequisite-patch-id: e9132f8e053568f4259ae33a5f0dfa7d14f6bb43
prerequisite-patch-id: 034cbc5c4004f7384122e454edaf10118495bb1c
prerequisite-patch-id: 3f415cab42569c0fd8d88d3de9775a57b719f82e
prerequisite-patch-id: ba94f33f11b19e08820dee482209dd1ba0d57523
prerequisite-patch-id: 060f698bfdb0e16c64735abd90e21f699f975ece
prerequisite-patch-id: 0451e6b0527b17f006d6649158abef8ae9010170
prerequisite-patch-id: c7e7e403930415790a6075778b9c4851629f54d5
prerequisite-message-id: 20260411-tsc_timesync-v2-1-6f25f72987b3@oss.qualcomm.com
prerequisite-patch-id: 898bad65110d5bb8a51ebadebc00d21b0c0eddee
prerequisite-patch-id: 927a45a5a418489c14481413149cd37840019354
prerequisite-patch-id: 927b714345dfaeecc74ab17645bd73c62a0ed51d
prerequisite-patch-id: 607cbbae4ab145955ba10db4c0eb2ec507c476c2
prerequisite-patch-id: 3eeed070306fd8e1dd9a2edc11eaa91ea3cc9115
prerequisite-patch-id: 77a89f3deee3b2a415c008fa533f3faab7e709ad

Best regards,
--  
Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>

