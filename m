Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796726490;
	b=a+nDv5ULnseWbgPBCTcwGR4YaknqV3ilFgTvVPFZVhxkWfLKOOpvNZrP0SYBlk4kLWew
	 nqhgSbyli5HPNjGK+xwpRbyTRWYNDsFBdcBxMgl7RTAS5faNcMxK4Zcyg0K+pL3RdLFk2
	 20Q3emTrFAOW8osGASMJ6mLwVqRpL516IuvAiYSQIIyetu7UulKohzR5dyDuZCIIYZVjv
	 tYAJsXzLQXpHzemtUikrD0qRztL3DT48LzpMdqViRqHtfxVhi5YP+CIAPY6ebhlkTLEAQ
	 UynYySi+//VTSLUxga4gb53QV23iddVOywXSk7cFVbE0JVKeFWhvBxlIoznx2ixkpTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726490;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2OUSdysvoDChZPgaeedtfrCKghebo8ciWYLP2SZWiO4=;
	b=cZZO7n/iFdN5Kn/xKBsmgzgbrKlAtIOnjHS1zA80+TVC8RLkVzjy+BVteDho6jBEUipA
	 rfPb5LgB3TvsmwdImQVVWzImbUsDAn2bJvIozpYa7DTR/u9STAB8+aFCALN4BEVYFw7Px
	 Kh3q8Ua86XJtBnsFYDozqi1EmmkdJ88RutK8VEL0a+VStWkNt8mfsV5VW+JptHFlfnqXu
	 FC6bD1I8kDrn9ax+MysulmDhvmQdMKsCS5QEqhH0pxlrM8EzdHjW8oT2iia00ZlJJgF3I
	 4kJ9ZJ2kZXyyVh9kqmIF5jQzBW+1UevTskXrWLdD4QYDpklPOEMx6pPLcb3bJUS4ipQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZWBArLR+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WoDaPcZR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 643A5606A330
	for <linux-pci@vger.kernel.org>; Tue,  8 Dec 2026 10:41:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 643A5606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZWBArLR+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WoDaPcZR
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B886miF1745464
	for <linux-pci@vger.kernel.org>; Tue, 8 Dec 2026 10:41:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2OUSdysvoDChZPgaeedtfrCKghebo8ciWYLP2SZWiO4=; b=ZWBArLR+Xi0x6fpo
	oHhHN6BOU1t6J3x8Nado/qFUzHdq4BEkYfomiJ84bSUsU3Zeq+tfOLjpDBep0kRs
	NH3H0sNKslHujFqM78E7Glm/Lp4q0WOCFK0t5hGBZ85ZL+TNXegofmJUX8BH39Yo
	xPkbo1QlV97aAdTa79U2N2gx+fgFXebhH/xvqttu5BOLino1LQ2nkiogvOCotKNu
	DbLrJbfBXP2rYyKeYd2aXN+1iYgqDJ3Z7X2wuEh1HyyEvGBZEEtm1Kv9k87pq52S
	GNHhdHMjXrch5d5U425lyhzxZAgE2pIkS15QXZcvoRKMYGoJ5y9dnkgQDyrMUbUM
	SOubOA==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3erhqn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Tue, 08 Dec 2026 10:41:29 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cd65070d3feso463896a12.0
        for <linux-pci@vger.kernel.org>; Tue, 08 Dec 2026 02:41:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796726488; cv=none;
        d=google.com; s=arc-20260327;
        b=BWtaKSsYmYheXPeNPy9UvqvRFgNsyYfwLur1NY8kJsANgRE85O0RpF5VaXyb1Pd+Rh
         OBttdnQyrdBiAibnhgbdMinImP0tQxiS1SUikRFiRrIIadoHreIoGhjrBjGZtO1fJHGf
         CXvCAcL11bpvjAY8V6N86DSvoonj4C3bhYJOadcA/z/gHfwznKS3oUNCsT2IkXu2vw8H
         7R+fskm1B0Hl2cXTno1hXF9te0OQlZcA7E35fR2/J4aw47HyZvPNL0zzCpTVQXsFHyxW
         EyDfkV8fP8H+dk0s2zQTnV5knZ89xksMd3gK4aUHireUMMy7VAEMEfrOVuiMtHy721pi
         HyEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2OUSdysvoDChZPgaeedtfrCKghebo8ciWYLP2SZWiO4=;
        fh=UFs3IaQ/Omuhjp2RP0m4tw8zzyyXOcwYzo2wwjwHePM=;
        b=iFcJzvm3OBMu3r1D9OFAY/TDYh3Uf5v6D1hSAyjk6WdNtSzEmyiUOVR2oydYa4MZD8
         JV8RJmHPO1pX3p/hXKEg1v4dsV/U/rXPgvmhYtuRDSnZat5OD2IPGPT7vJkPPzBiP+q6
         +IIu/j7LYtc84dJUiZ2+tC1U8XUen+H6ZldwcQEJjwnHThtD7Y3xTtIVddtfgum3OjxE
         IuGO50i3c5kDgCgE+bXGCAXBWk6FPUKXMxpMLPcjo3V9+6h9qe3nSApkg/LdblboFsKZ
         wdexFGwcZ3qjFAHqrJq6Mh3VJift//U52y5tM4DUru0hBJfjkFN48Rz0azbix1uvjc4Q
         SInA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796726488; x=1797331288; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2OUSdysvoDChZPgaeedtfrCKghebo8ciWYLP2SZWiO4=;
        b=WoDaPcZRYKfxcs9z06RSUJS+JWRg5L97YidevtUcfsA3TVAXOF9Q0kQZOIFevfqxZE
         nNazOCpBizUH7Kwc9uWX3ID2pSmAq+ShfaEqjfH8zcwxWz95vjgLQyY/KJg1c5RRgmoH
         g1UYWwHPXrgxo8Zqi6x80v25xbNKAM9qtJ/UlKfVpVL+9cVj402g6n/yQxo1+GUO138X
         9FrVCkkIcmWps4vrA+p4qG/J61x8uh9nIUweOlzf0DgCc6JIm6dXcHU7tiuIb6O4anvW
         8VnmZgRHJ6WMPyaVqRI+Gjha6dgknCOc2oIe2flAUIRCAbBkCwXJGaDrF24AiuB0VOiv
         SCsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796726488; x=1797331288;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2OUSdysvoDChZPgaeedtfrCKghebo8ciWYLP2SZWiO4=;
        b=2GcEkkFI7lhFYRHpJwrirD4ZvoDYuHsmjbbqydFBQun/gkC22eGMMBfzdt1lqMNoY8
         ddADmrThO3YZ5mZ3EKHqq8eFJY/HbUdVulO1/fi3ykgC29HFzg3ViHXHmuoZM6mcy/9r
         ySZYh3sbH51D0QLGyo4Goryu5iibU2+fdVpSgg1tPnoHqGlOq80AYGpxkTmphLFk6wdd
         EF9levlLTqG5wWiw9RGRNHz2lA0DlQcIE0XUVGEigpqxgzmG+1f/lW3uH0MPacWSdTit
         5toOK/6C+LS07A7HSw5P5ZZy8wK2tn3f1A7LsIin7YeMrr1HI/zzH+Wf+ex/PYclCFNK
         iTQg==
X-Forwarded-Encrypted: i=1; AL+hErEQy5Nc10OgQKGp94KlTk5kx4+WB8Ybh/sFXo7UI/Qirqn6PoLiU/zzIVfYBThja12NgTjEoo7XqvY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGu3BvsBeiZlJXq+IyZeWsOzC6gQzskjwB77298hJkZtEkWyC12
	PE2P+0CjWl6FyEx2/4zx2LnBDQURc8opaRbw9JNSokonP6iRs/f5uy6fj9MxJzx8ZJzE+uMkC3j
	xeNkXWLBAjEyTWYMAass91G6EWi7HcguTr5GPu2X37AUR7VJihaHLFJrTtKZaj8Nz59JBhPQDzX
	6rX+TZ07gfEfpELRIEmyH0yD6eZZXdX0N997HGGg==
X-Gm-Gg: AZFdTZebp+wrPSrh4R+4945x/FtOuJV7F+F5NjiAQgRSqzRM/L5YapQRhp66OntMyI5
	vT8nCNGRjbB18qs43x1EkZ31frdjRuG8KTse4GM4wJGbbNKMoKVvCIF1Wr0eYT2I+iCfoxmRR9C
	Uemf3zuwuopPwCKJBUv+2zJgRQeI6oOCo+Y6vfqp6jRmz45fxeRzj1UeJ9hA==
X-Received: by 2002:a17:902:fd88:b0:2e9:199c:f800 with SMTP id d9443c01a7336-2f3fe845500mr16140645ad.37.1796726488123;
        Tue, 08 Dec 2026 02:41:28 -0800 (PST)
X-Received: by 2002:a17:902:fd88:b0:2e9:199c:f800 with SMTP id
 d9443c01a7336-2f3fe845500mr16140535ad.37.1796726487655; Tue, 08 Dec 2026
 02:41:27 -0800 (PST)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-5-9d9ef2e48434@oss.qualcomm.com>
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-5-9d9ef2e48434@oss.qualcomm.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 11:41:15 +0100
X-Gm-Features: Aa3M54po2wWQmUc1KaE6FrbKxRelc_z_dqebU4nmyMk7ilGeoCpnZppYCGhSL18
Message-ID: <CAPx+jO8+JCNQ4fMqvGjrL6Gek8HgnUVA-Yz6JkBXBMhP1qzWAQ@mail.gmail.com>
Subject: Re: [PATCH v2 5/9] clk: qcom: negcc-nord: Register set_hwmode_dev
 callback for USB GDSCs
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
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: uipw5K9Robv1kv6dZnG3z4_HDhjNKBkC
X-Authority-Analysis: v=2.4 cv=QaTzLcbv c=1 sm=1 tr=0 ts=6b17ded9 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=YItbXUUC7HZeSR3BX0gA:9 a=QEXdDO2ut3YA:10 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNSBTYWx0ZWRfX7h3a66CF2kBi
 mW5PRs95rdYtLaFY2a8qUbsgkfV2iI8meZoLdVYCWS/hinBUZX7yD7zon8kjE8lZf18y7gQ18GK
 A2nelympq4Q0FqCP2abXZ2475Vs994U=
X-Proofpoint-ORIG-GUID: uipw5K9Robv1kv6dZnG3z4_HDhjNKBkC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNSBTYWx0ZWRfXzoc9zPK/yVRG
 BxTUaHCngjC1e3bAaXs6hgIWUb4bdJI3/09iKo43YbYvkstOLv1gYBPw2Q+2FD0dSMTf2IaZgZq
 tFcMEjPXxAcwIr/BCLmVl8S+JlDTsxcHdyweZfSBIM4rNsM6SuwWfu3eLzZ7YfAN9lQ9C73NLDE
 9HD7X+uo1WViXOyfTxkO5GItUCgYRMmn4vjRZZx2D4oeZGt1L9bFeTjbONizdlgWuYlKVcGK/Sd
 kx23Kg3vJoH+cgZCQMtStMX9PWNrItWS3c0sPNjcP83D6eNgpuRhmmLkk5vVf/83iO0nyGz3jtj
 aEMkdEZZ+1Y2RJSNi95n0SfE4gB+yYq+cbcUNt+UtHbVpGNGc2iWuz43zq6hnryzA4P2TN0fjXh
 FH5bT3zmhMjLwffG7VUlGSzht/EBhdRxHT42RrWKdXxmXRYfZz1BtlwirL86O2As/cXTljyZxk+
 ZS7Jm2c4U0WBM8cZ+XA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 phishscore=0 bulkscore=0 suspectscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080035

On Tue, Dec 8, 2026 at 4:46=E2=80=AFAM Jagadeesh Kona
<jagadeesh.kona@oss.qualcomm.com> wrote:
>
> From: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
>
> Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB GDSCs to
> allow the USB consumer drivers to keep the GDSC ON based on the
> requirement in USB host mode.
>
> Signed-off-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>

Reviewed-by: Ulf Hansson <ulfh@kernel.org>

Kind regards
Uffe


> ---
>  drivers/clk/qcom/negcc-nord.c | 5 +++++
>  1 file changed, 5 insertions(+)
>
> diff --git a/drivers/clk/qcom/negcc-nord.c b/drivers/clk/qcom/negcc-nord.=
c
> index 0e33737475d98f1c37853a5e234831d03dd50aec..78b5f551d61d7f8a5d363adb1=
f364135ffe1b3bf 100644
> --- a/drivers/clk/qcom/negcc-nord.c
> +++ b/drivers/clk/qcom/negcc-nord.c
> @@ -1711,6 +1711,7 @@ static struct gdsc ne_gcc_usb20_prim_gdsc =3D {
>         .clk_dis_wait_val =3D 0xf,
>         .pd =3D {
>                 .name =3D "ne_gcc_usb20_prim_gdsc",
> +               .set_hwmode_dev =3D gdsc_set_hw_stay_on,
>         },
>         .pwrsts =3D PWRSTS_OFF_ON,
>         .flags =3D POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
> @@ -1723,6 +1724,7 @@ static struct gdsc ne_gcc_usb31_prim_gdsc =3D {
>         .clk_dis_wait_val =3D 0xf,
>         .pd =3D {
>                 .name =3D "ne_gcc_usb31_prim_gdsc",
> +               .set_hwmode_dev =3D gdsc_set_hw_stay_on,
>         },
>         .pwrsts =3D PWRSTS_OFF_ON,
>         .flags =3D POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
> @@ -1735,6 +1737,7 @@ static struct gdsc ne_gcc_usb31_sec_gdsc =3D {
>         .clk_dis_wait_val =3D 0xf,
>         .pd =3D {
>                 .name =3D "ne_gcc_usb31_sec_gdsc",
> +               .set_hwmode_dev =3D gdsc_set_hw_stay_on,
>         },
>         .pwrsts =3D PWRSTS_OFF_ON,
>         .flags =3D POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
> @@ -1747,6 +1750,7 @@ static struct gdsc ne_gcc_usb3_phy_gdsc =3D {
>         .clk_dis_wait_val =3D 0x2,
>         .pd =3D {
>                 .name =3D "ne_gcc_usb3_phy_gdsc",
> +               .set_hwmode_dev =3D gdsc_set_hw_stay_on,
>         },
>         .pwrsts =3D PWRSTS_OFF_ON,
>         .flags =3D POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
> @@ -1759,6 +1763,7 @@ static struct gdsc ne_gcc_usb3_sec_phy_gdsc =3D {
>         .clk_dis_wait_val =3D 0x2,
>         .pd =3D {
>                 .name =3D "ne_gcc_usb3_sec_phy_gdsc",
> +               .set_hwmode_dev =3D gdsc_set_hw_stay_on,
>         },
>         .pwrsts =3D PWRSTS_OFF_ON,
>         .flags =3D POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
>
> --
> 2.56.1
>
