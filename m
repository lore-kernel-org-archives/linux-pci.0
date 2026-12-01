Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796124105;
	b=PGS7R6P6Fsw5SZTmwtMiRon4VBTY26SuTHuBOofhlAO8pfAj++4ZpT4qm6TDw/bdzOFv
	 FNv9AYBeLwVwBLI/Hecmq9vr7mGLIgX6QqUUHtjlcTPG5UdiDvV8A47uvfvOyoeoGxAiN
	 Kk+yZvUXSrOs/MpZ835yPyIIwfKx2d/fcMQA8egV0ZMDJK/kXbq0Ulf4v1ajmK72fZLYq
	 n1flz41Y4TMhyOBiar37Ro3KnAOdkcQctpwXcmO8g1haXheWX4oFNoTRBK5Q0csn24uBF
	 7pR4V7t1JFPQ8TxH08VzF/Oa1ERihDxypa1VKFdN0TF+stqZFWRDu4lWEkJQpF+VecA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124105;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gpt9EBhX6VaFq4ZZzPtSKYBW+92/C6J/9xTn5HJmSIE=;
	b=OdxMkNgEaIl7/ClWVkPeHkOzUD8SR7Dguv2j6CeAUeVNqGuLMCBxgZyEooOvQIBS7/Q5
	 vOFr0Pl8YcmWOugq2gB6nqBF4vaRE5G2wP4N8mD8sOJPTmXbG0Ba4462V0k1KIfxcAXJq
	 a7ZBPKpHLfxyNjCmP4J6FkqeCuMR08WjXsU3MVk0xdHLFHTYlMRLVe22LjhKOznk29dD0
	 7NrXI0Kr9Of4L1JzENDnZeAmfTmVYj+74sFUEjQTn2s4j7ylQJKRQqTSYHeI8pImuUW6b
	 4umrOEcwSfKzG+HhmQ7tSSTNjsSEM18on4B/8hvDfoD1H/2MSCuVB9ALkazIBAV/Pww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PpiVjA9y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="I/nuFjoi";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62DF5606A327
	for <linux-pci@vger.kernel.org>; Tue,  1 Dec 2026 11:21:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62DF5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PpiVjA9y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I/nuFjoi
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1ARWgU3032835
	for <linux-pci@vger.kernel.org>; Tue, 1 Dec 2026 11:21:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gpt9EBhX6VaFq4ZZzPtSKYBW+92/C6J/9xTn5HJmSIE=; b=PpiVjA9yxPkUG7/T
	WqWwSJ2vS5JorQVIKUHGFJDiotcN6Nx5BMLbu9Jti+aeuiaoifSDQazzioMSN+ST
	9FM59jnNmo/iqO/ozemg6oYoNkQdQxX1rLHCD3+57iYKlzwoKAKvMJ+LlstgjOMf
	UknTJi1zobR6p/neDnkB3QcRTD/aD9ExvBqW6QnHmhmlU7s4b7hH2E5HiEHOpzKq
	kAduyPrRO0q0gW9LVQhgkMifG07fkWoAGYkA+ussx1Opdkh/LGdpsYtQkEkUIS1F
	TtYFbonXopoipWzXff1SRAmGiLrDAMhLNL9CTyY38Mblg/4sFYYc37YWqI6A5U8v
	65vAkw==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ta1guk1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Tue, 01 Dec 2026 11:21:43 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-89e05d31e54so8188527b3a.1
        for <linux-pci@vger.kernel.org>; Tue, 01 Dec 2026 03:21:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796124102; cv=none;
        d=google.com; s=arc-20260327;
        b=VbKkRuYiAriVEN3MBZKbQ9C2q8S0DV6z5GK82nXLn2dBQ9jDDmq1DQQYtTa1r4xJnH
         +9Nl2f3/fG2N9kXdUkH9lhsBr9yZxzuciWI4fk0qS9xnG+klb0GfD4oQZ+VQhSQPeG04
         5EO92ZyknFdPTyIR1CI6/jhswPk873gSLISa5RjqEfI+6rqIo3bdKDdaPnqhPLCrU8d0
         zWQ1GbIvfyL+YUtbw7+VUgflkusdlhWRpxqNLC1yeV+HB2qohgBfsrtalClwkja+Zi+j
         dBuXzKeliiV0rMxzl40XD6r2HhFsZXmubIOKlv5Wxe9DQKCv+rM7IKn/JGbBxJxdXJIJ
         DZRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gpt9EBhX6VaFq4ZZzPtSKYBW+92/C6J/9xTn5HJmSIE=;
        fh=qDjLG74ELZEMcVGEh9yO3fzT63f+spz3qfpGl9vBYPA=;
        b=c3Wwys6IyhjF/6fjyTOQeCo7Zx20BSHDJboCKB6O/PK1II6f3aVP+kiJEkzAxL7AIO
         hhDFHWWssipJ8IWZ626Veu6gc5rECca8C/TBOa2A9P9lp+Ypam/lgb90leg5xDsTZ9JM
         Is9tvQ2dN7h7fu9M3RgGyoc2Wm9/f1kStAYvHaffSrg41XhcYKpbNLhm/38F7xN3HcA5
         VY9kdcKVVo9f/JCv3nDJWDfwawCGawjgg2SElbHMJU+tuoVVK0htR6FCrzEpBc4SfpMc
         x08ZCJVNbHJ6Xk9g56gYwGo3e2wfmiNQYRg1RughG3behLC1VwopXi1gJ5OUnlnkvbmU
         8hyQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796124102; x=1796728902; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gpt9EBhX6VaFq4ZZzPtSKYBW+92/C6J/9xTn5HJmSIE=;
        b=I/nuFjoixOThRP6RRr5w/eBHLuOC1Ysnx94pDq4J4WhJoWr4dX0Gv2o90n5IBNxIo9
         Fahix8gj+M0In6TzdQj+VR7aGzQuVgrwvIC+JQpmt0gvo7nE7mKO0OpffQ0DAsEPVT9u
         nHyFYvXO7SiK3S43i6nk6IgTYZQdCanvIOU5mxJZF2EQkVtk28qXoyJELKKpzWDVezAU
         wwNY2ZITwIUEr1kEktfgBJExTKaDwaAzhZhj0lKC72yOhgDo2qcJpNUI5PVjAzM5ptIp
         A9BWzoaS8jS+rsTY9FSJI6A3whn1nTrG3c6Bj9kiK17ZyBjK1Ojfjb21/cCC6A7dgUl8
         tlug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124102; x=1796728902;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gpt9EBhX6VaFq4ZZzPtSKYBW+92/C6J/9xTn5HJmSIE=;
        b=RdmeB5xIO5kzOy9KoqW1PWFzLrwQ/M9hGa7yPlLWgXPX/jPdokHuPkY2G6UECX2agY
         NdzwcKC8RJOlqj/oWbd3Y4nvH78tv70b8FadD7kRukOCatwpqlZksr61FzJphPvjtZ1x
         yZiOOsMWg5qs3DVKfqRMIueFGw3khuLWUQFWTZOSRHEa0q9w3dbnm60mB32SfOxGN0YV
         yrYuEgAzUkJ/wPYCBufbeAXkUfx5CQP+c6tPPf1FhjfW8m5SvpuloBelTc0UMGJNSh5+
         xWIA6dAb2e1A0A3JhuehrKvJFzZcBdEukTXyc6/zRNh/hYORq3vop4dF36tNEccNnoSv
         GPgg==
X-Forwarded-Encrypted: i=1; AL+hErEeOVaLaZ2keF/wJ2UFVYPTa0GUYog6HAGBSJLcPj1yunEsQL8l/zrQn1E+QNSiF3MEQeR/MBL7LbQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8SLiOXKUmelrnAYpK1LUUBmgJ4eKVXuPQ3ycJdsb9pZ68tLlfy
	l/Th4vUSbuhO2reA9jI+rptmMjg7pc9r4Skywion/pLBB/iXfkTVD7SBpbaFc4R510SBpVb7uZV
	8bEp8cKsXkDYtHnlJQUHhcmYcIYlBxxadEVw58lSgUNXNPrIRrJkZNydd3XF63CPtY0ep39/Seg
	AzSWAed/NFJM0ZVbX68wCvDoOaHN4mrIpmAHaLnw==
X-Gm-Gg: AZFdTZernxrlj1hr0X//ket9bxXch3wu8vYk1dTNTnbu34ZtEh1Q+fUtDzpkSPpLRxR
	k9yBB0Qs8MLL8jr5kQbMmEExhfQlpQRpajSpLMUay3AYyHqRxyJvv0MOMIMD0R6r5J8agvlGNGS
	T5MqnxD3VMrW02fZfXhHjiYANUitQ/1T1yJXHVL0A1CcKADP3yKQKro6i6vQ==
X-Received: by 2002:a05:6a00:14c9:b0:8b6:2ff7:ab9c with SMTP id d2e1a72fcca58-8c87c09e818mr32375208b3a.27.1796124102080;
        Tue, 01 Dec 2026 03:21:42 -0800 (PST)
X-Received: by 2002:a05:6a00:14c9:b0:8b6:2ff7:ab9c with SMTP id
 d2e1a72fcca58-8c87c09e818mr32375196b3a.27.1796124101591; Tue, 01 Dec 2026
 03:21:41 -0800 (PST)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127-usb-pcie-gdsc-suspend-v1-0-485a08ffdc6f@oss.qualcomm.com>
In-Reply-To: <20261127-usb-pcie-gdsc-suspend-v1-0-485a08ffdc6f@oss.qualcomm.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 12:21:29 +0100
X-Gm-Features: Aa3M54obKiCHXX9ipsvzmxLeD2ab41juJaiUlS0azHKK4-sIOz4o3nulxhqxAj0
Message-ID: <CAPx+jO8zmqEo+VN33zk4+sAMLU6Wd8k+mUX32RDsihbEQ_d0Yw@mail.gmail.com>
Subject: Re: [PATCH 0/8] clk: qcom: gdsc: Allow USB and PCIe GDSCs to stay
 enabled across suspend
To: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-pci@vger.kernel.org,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
        Prashanth K <prashanth.k@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: KmWNY2GuLiJDRpGAt5ZRY_poYkSEdIjc
X-Authority-Analysis: v=2.4 cv=SpkFe/O0 c=1 sm=1 tr=0 ts=6b0eadc7 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=yxY-ol-KuWQ-sZKbbu8A:9 a=QEXdDO2ut3YA:10 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0NSBTYWx0ZWRfXybm9jms7qQzj
 wkBbPJfBzHdUCv+s+Eg5nD3PV4jW0moDy2rgljy6wsQQOp5GjAN5PxktZ7a+JL0O6EfqgXfdUyy
 RutFBh/GFgZKhxq7ZQ1ugfpbOoiJs8o=
X-Proofpoint-GUID: KmWNY2GuLiJDRpGAt5ZRY_poYkSEdIjc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0NSBTYWx0ZWRfX9KhlsPdm8dwI
 8c9ArnX8RtH24Jr+5fCpBIfSaaMbojBfhNVTwK8QXMM8V78Ge2uZfW3Pj3ZYOHzTBpuMqXOq0ux
 z2dBflLdKIPCzyIrf6Tk8A0Q7vdLg9s5B53IbI4+Oi2FRmA/Aq3Ijgs2yX5UJ87M2vi9uwp9j6h
 AfpVH9N7mF3wRn9ZzUuMshqjUsv/rFcC1TDGDwmnOTcopQx4AqTaPA8jXAED5kdWUQN7MEyV87J
 pWmUxl66NJHzEOksGCA9Mq1eoFGaaY++wNkrtmKDVhtd6UeQL6pJ4SS/BRmd7fMulRvXFeNFAPz
 3dCXbN1F2a4lGcSoZ3n7x4EPgqFUGRvngmcQpBHN9Fj+niHw8vehfdItRYgNVNdrzcYu5KopYyh
 x3630anNkV2W/NmzapXwZ3tIVns7Gq463Q83f44bqk6KdcOOmyK00ypG9J44XAVIjZeNkyPbwRy
 R8wd0FNj9eBgI76854A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0 spamscore=0
 phishscore=0 adultscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010045

On Thu, Nov 26, 2026 at 7:59=E2=80=AFPM Jagadeesh Kona
<jagadeesh.kona@oss.qualcomm.com> wrote:
>
> USB and PCIe GDSCs on some Qualcomm platforms need to remain enabled
> across system suspend for certain use cases, such as USB host mode and
> PCIe non-D3cold. These GDSCs currently use PWRSTS_RET_ON, which keeps
> them enabled after their first enable even when consumers no longer
> require them.
>
> These GDSCs have a HW mechanism to stay enabled during suspend while
> allowing the parent voltage rails to turn off, with HW handling the
> parent transition to active voltage rails. Use the existing GenPD
> hwmode interface to let consumers request this behavior only when
> required, and clear it once no longer needed, allowing the GDSC to be
> powered off when unused.
>
> This series adds the set_hwmode_dev callback for USB and PCIe GDSCs on
> Qualcomm Glymur, QCS615 and Shikra platforms, and updates the correspondi=
ng
> USB and PCIe consumer drivers to use dev_pm_genpd_set_hwmode() to control
> the GDSC dynamically.
>
> The clock and USB driver patches need to be picked together on Glymur
> to avoid functional issues, since the existing RET_ON flag is removed
> in this series. This approach can be extended to more targets in the
> future.
>
> This series is based on top of below qmp phy suspend/resume series and
> depends on it:
> https://lore.kernel.org/all/20261113103111.156476-1-prashanth.k@oss.qualc=
omm.com/
>
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
> ---
> Jagadeesh Kona (4):
>       clk: qcom: gdsc: Use GenPD hwmode to keep GDSC enabled across suspe=
nd
>       clk: qcom: gcc-glymur: Register set_hwmode_dev callback for USB, PC=
Ie GDSCs
>       clk: qcom: gcc-qcs615: Register set_hwmode_dev callback for USB, PC=
Ie GDSCs
>       clk: qcom: gcc-shikra: Register set_hwmode_dev callback for USB, PC=
Ie GDSCs
>
> Krishna Chaitanya Chundru (1):
>       PCI: qcom: Keep GDSC enabled during non-D3cold suspend
>
> Krishna Kurapati (1):
>       usb: dwc3: qcom: Add support to keep GDSC On during host mode bus s=
uspend
>
> Prashanth K (2):
>       phy: qcom: combo: Keep the PHY GDSC ON during host bus suspend
>       phy: qcom: usb: Keep the PHY GDSC ON during host bus suspend
>
>  drivers/clk/qcom/gcc-glymur.c             | 46 ++++++++++++++++++++++++-=
------
>  drivers/clk/qcom/gcc-qcs615.c             |  3 ++
>  drivers/clk/qcom/gcc-shikra.c             |  3 ++
>  drivers/clk/qcom/gdsc.c                   | 21 ++++++++++++++
>  drivers/clk/qcom/gdsc.h                   |  2 ++
>  drivers/pci/controller/dwc/pcie-qcom.c    |  6 ++++
>  drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 14 ++++++++++
>  drivers/phy/qualcomm/phy-qcom-qmp-usb.c   | 15 ++++++++++
>  drivers/usb/dwc3/dwc3-qcom.c              |  4 +++
>  9 files changed, 104 insertions(+), 10 deletions(-)
> ---
> base-commit: 47588e4c16d8876d3058bcec030ed8a016794b9e
> change-id: 20261126-usb-pcie-gdsc-suspend-7a99c6b62406
> prerequisite-message-id: 20261113103111.156476-1-prashanth.k@oss.qualcomm=
.com
> prerequisite-patch-id: d39d8cf075595b668e85fbc6c3cf7234c318602e
> prerequisite-patch-id: 5f7421fa9312a84661ff4a87e946f315e8dc27e8
>
> Best regards,
> --
> Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
>

For the series, feel free to add:

Reviewed-by: Ulf Hansson <ulfh@kernel.org>

Kind regards
Uffe
