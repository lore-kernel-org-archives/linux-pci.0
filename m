Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796037766;
	b=QFt81j70AFPkj3amGsCuWDIru4wjiv1ajZidtTrvsQucF3fFVFozlhekoJcKWJzSs0Ii
	 GmbSjIzNGkbgJ8gWQUHWSqOOZyp81qJKMGlt3zlxjN6JWUxMOTXPvR3wD5ateuHe9l4dE
	 GHEA4yPui/FE5wQ0ZvN6AcS0VoDvcpyKbLn6zz8WlG5SiCLBGFmeZdGeGMVRxn3B9WitT
	 eZnI9g7NGA/6vTCmyjHecLMy7ympP3Z4H3ScekKuS1+c7Uhy5nbUAUM2RS2iuAYsYlxr3
	 hweq3FBfXUmQK+srHhlDGeTvLZXSm+qbnfdmNzKfKm+JxYhrh9uU4APyWWrLU9IURhg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037766;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LWL6VdTm03uhnR45t3/kV6dfzsTaSmgG2LdtjpT1jnQ=;
	b=UXdOxccDLr9CbcFNPqiMTOthVF9A4I/mYmTX2NgwmTHLdCF1outlRwCxycrkuK7qFx5K
	 qlVjxdvW8cqGrSXMzVTB/yDaWYmOZDbKIhmlZl1BYsPqOb7/7DY5DEIUVcNP83Il16YEP
	 ghzQCDp42C9MoiFBF/nVGxAEv/CU2JFXp4o6iQOCU4xogfu74fWS7bi62WacKaIsUEae9
	 HWrxsmRRjSWZIXCF8DpnOSTsWlAsH+1QaXL0X0BfSYUi+Jlcme32gzSc17End/iRqnWpU
	 y5aG7kusJFQeNqrTxS4KXTkis3B6W2XKz/nWN9dMi+M0oDo/Is3dOSdykb8HnZSBq0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pL9TtKUV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Nx/C+MLW";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60F48606A31C
	for <linux-pci@vger.kernel.org>; Mon, 30 Nov 2026 11:22:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60F48606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pL9TtKUV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nx/C+MLW
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9Uxn12003997
	for <linux-pci@vger.kernel.org>; Mon, 30 Nov 2026 11:22:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LWL6VdTm03uhnR45t3/kV6dfzsTaSmgG2LdtjpT1jnQ=; b=pL9TtKUVbn1uUR2H
	7zvtCT7Pe1Rgpk0JNmqyaRS+Tx3PHb8oteDrtiWKvIUJSNhkOPc7ims67cWogEBM
	oYQYgD9t3IE1pLgdMLKy9kFHU5bbCrXAj79m+ibmCFDcQ2cJ7MTks3StXeRbRuFA
	Jb7jR2YEaIdhRnBq02bwa3e+9pmJafnDBuBpC5mF8n+KE9VeZFPV8CNRwTmqBzYu
	LFKIO/iUdLlDB2OhZ8KqsIkTR2R1DNb2+x59LgNjH1UxnZThjpsMabAMZ+a6Z1Ki
	obqpeamKn/4JhYJ/PtfKcqHGQmU2EcYwhGTzsllQs7H/W4RJBfYecZmMtpserh9L
	3sLmMg==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477h2vc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Mon, 30 Nov 2026 11:22:45 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8d3a6306dadso1628977b3a.3
        for <linux-pci@vger.kernel.org>; Mon, 30 Nov 2026 03:22:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796037764; cv=none;
        d=google.com; s=arc-20260327;
        b=pHzt0epQ1MfOqyxBPF79CEfKysZYhY8L2D9I8natR1HpETaNvgOedXYV/OjaBnzhAS
         Rqd5nnEXffIx3GAs2CVuvtSmWmB+0UtjByahWRqhZXWVj3L8AjiO5sgaEseboZUdLApq
         7EUYIUFJR8287DY66p0U8I7CaX+CvCJVdSf0lw31/EB7pvreE3ghlIEsrP5hTijKOiQt
         McM7Lck/GoK8EqqOpD94h/QW0WDvxaAAYfSt5VEts9+2s8ddwchvzvJDAcrAhhrVtebR
         m0keHbzbdfa2P6Cr88eJnmQMkG4kukNpqhjnW6uVjnOXODfi8gzXiAMABknUquyzV9ME
         uA1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LWL6VdTm03uhnR45t3/kV6dfzsTaSmgG2LdtjpT1jnQ=;
        fh=GIoPdzt5IhNduh2/yWcl7/doxdMHMRdRy2cl1z4s0Kc=;
        b=AIlDQgKJXX2IxTFsmiOsAsHg2+irzm08KEDzkFQuTDesU4gWvvBiqRyasRC2r2NAON
         95Rx4JV94pwzcF8n8E/K0CAW2thyJWe21eAm1hvcIQ/0i9KnLENHJbe6sIVr1E2D5SW6
         PJYthZvE0hs+al7/ojnYfe8OEPaeaEuWurdLdBFJPnaiEGL9L88SzW5P8kY2K9YOUeTe
         cjK+gZ65L0dCd6E5mAnzevC22fWFhNqET8QOsfzVkMZym3LvPX5ZPU14n1+T/pOY4RsP
         HwSK+Y/23poFtI8jm4pM5hSHGcn6Y0One4hRBftGDs4RC55Mw2DbrV8F1FBOu7s18JLh
         p6Iw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796037764; x=1796642564; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LWL6VdTm03uhnR45t3/kV6dfzsTaSmgG2LdtjpT1jnQ=;
        b=Nx/C+MLWXqB+xBkEKWs31gengBgJC6ECMmm5zvpBMhHY3Xc8ASF3zWYG+myLroDgpY
         ziL7Aa9FESSVs2q4e/5xBpk6XCiwjTLABQUZtQGyz1EWqbfBh9qbFfnSofn/DAs90z9U
         rYFvmqhWK8lDz1qGhFddRNEchPFnU5rqGASs5Y/euOEgAWKP83Ca7U8d9Ng6hn0yDM49
         x/7J7Kg1OBCOSfNv4p1HgIjBhZmeakAn4P80D41VXvdaeaOJX+ZTKlBwVQrf/JaENRQv
         /I2kjN8HEkN0WIRYa7LbSkgUZXGQ2ps4q+mEK3+SkmaAH8yt5O4yJpqvZXiDRdGN7cZ7
         /sAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796037764; x=1796642564;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LWL6VdTm03uhnR45t3/kV6dfzsTaSmgG2LdtjpT1jnQ=;
        b=2t10nnneAxrV1TOhrEo9EyQFcXHRQQZJ97mutSkYV93icoi+pLmH7DMa/iQ64QHyJD
         fuWik7qHBS0pbvF3j8Q/siH/mrZhGb/f4qLudx6vA34D5ytPtekDAjrursGt2/44Q2lD
         /zyMxaW7ak8VQLvgFzM31Rcvr7Wzutd8PbLqVTZWhdm1XYEIqTbPi01Ho+qRGKfgJ0Ai
         Hfjot4LHvZydr0E+EH/ZLbonswgblKCIZMwtaOi6Pqb+fhHp4dWnBK2Gc5XgFDAvc3mF
         VkMjyAzP62BE1u327ROTN8+k3B5XOgiuDdwwvG/YA8jCmeMi6l8UBZgFtQRJEwxjl1LD
         pChQ==
X-Gm-Message-State: APuU4Z8bA82hmmN+pu0MalG+01EtrqYO34UmtsFrmWJaqvcdDpfwc2d1
	xAurCtjDOBgkQS4DfBrv7pTra+PDeUJiEcq7Ake8nnPD3K83n2VaupvrPgVNl+bN/vlDDXNfXNw
	/3YujAstgJmOUBK69Pvml5qq8xjHlkBhOEtZbHgz+tfvpxW2hSH3ik7T7uNQi3R5Qe7mw9iwsL9
	aCn50P+amHcHM1CTy6niaQPQlcJeDR4wIkSIZjwg==
X-Gm-Gg: AZFdTZc/6EkCt4yLWf78ibE0VdU9PsEF1REs9QxeO7vb9rg2jEczO54cJDOkkUfSO8F
	Na0yrk/a9zeeHbMzs5lZ+QnzoueMKVebtGTMV35MuGGX4LX2yKUeNj1g3pyUlUEAM9HPln7pOtv
	pFe3goM9OqYZPTu9quscoOsBrScNn0Tz9EhVVcui05dlGU+bbLHQLxyRMIeA==
X-Received: by 2002:a05:6a00:852:b0:89f:7ed5:865c with SMTP id d2e1a72fcca58-8c87bacc478mr30508762b3a.9.1796037763927;
        Mon, 30 Nov 2026 03:22:43 -0800 (PST)
X-Received: by 2002:a05:6a00:852:b0:89f:7ed5:865c with SMTP id
 d2e1a72fcca58-8c87bacc478mr30508742b3a.9.1796037763466; Mon, 30 Nov 2026
 03:22:43 -0800 (PST)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261109210714.3862-1-ilpo.jarvinen@linux.intel.com> <20261109210714.3862-7-ilpo.jarvinen@linux.intel.com>
In-Reply-To: <20261109210714.3862-7-ilpo.jarvinen@linux.intel.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:22:32 +0100
X-Gm-Features: Aa3M54qOMYDN1jpMstqGRUsDch8quc-VFKjnPxBmkcq1moQXVU-3OdgDx-gP900
Message-ID: <CAPx+jO8zsRQ4usGMQX4JSRopVmuDO4AA4hMNpeB96Gi8bJvhZg@mail.gmail.com>
Subject: Re: [PATCH 06/11] mmc: sdricoh_cs: Depend on CARDBUS
To: =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: linux-pci@vger.kernel.org, Bjorn Helgaas <bhelgaas@google.com>,
        "Maciej W. Rozycki" <macro@orcam.me.uk>, Ulf Hansson <ulfh@kernel.org>,
        linux-mmc@vger.kernel.org, linux-kernel@vger.kernel.org,
        Sascha Sommer <saschasommer@freenet.de>,
        Dominik Brodowski <linux@dominikbrodowski.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: Nvle1Y0xhjCa4xG0heo_CzCtbt_SsFKG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0NSBTYWx0ZWRfX8EuVKH2fJjCv
 dPcZB5vx81aENNaWytpZYJX0cLuIgtmRvR6bx9Eswpu5w8sMywzKxaoFPCxQm9X9Vb3qYy60JVr
 ZXadYqO/sqfOyJpJEpon7+MbssaZRvI=
X-Proofpoint-GUID: Nvle1Y0xhjCa4xG0heo_CzCtbt_SsFKG
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0d5c85 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=QyXUC8HyAAAA:8 a=VwQbUJbxAAAA:8 a=b3QJYkDzAAAA:8
 a=qERSdpVT5wi8nVa4vgcA:9 a=QEXdDO2ut3YA:10 a=IoOABgeZipijB_acs4fv:22
 a=ZYrClHXAzI6hOjfCDBRe:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0NSBTYWx0ZWRfXxzf2hiLkfDtB
 lygiKACV6TCHI+TmYfebcMV4pLUtOEFe+mrchQP1CUj4/1+58t2/z0ilmupwwtjA1QohDuXI7Gy
 x7EeDJJ2VO9Ctp1TBMdy6YtoW9u0g9kH1vhkQ+YBMZ5eJKAjiB79hjtbewNsPvtYOtQdwFiRSV6
 F5d7cd3T1MFFGeLWtIdUpdGTn2C4LP6shBtXdLLB1pY0490Kjlno8s3Wjt9eZ87U7id/utkieRm
 kwWhELiYPmo3kuXDXM8bQWunilstyFOELuvij1EVN1Yv2TY2hPhxzhvJeWAdE4Q3rdGtxROG7I/
 RpVO/Q7CSbRV4p3ku/rJYFSTxzvWVTJ1D95A9H+VQP3CMvholKe8zTvjCYDulXTqbYd4xcRcAzi
 lzERSSXsHf3OnXbGFmbMt8m5i/wWLKbZEHjwoFfur3tGtEmxrQdaJjRS3MAhf6UQOLjWdjtupqM
 3+C6sdUN8eZy5LNTZjA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300045

On Mon, Nov 9, 2026 at 10:08=E2=80=AFPM Ilpo J=C3=A4rvinen
<ilpo.jarvinen@linux.intel.com> wrote:
>
> sdricoh_cs accesses the SD controller through the PCI device of the
> Ricoh RL5C476 CardBus bridge. An upcoming change makes the PCI core
> ignore CardBus bridges when CONFIG_CARDBUS is not set, so the driver
> would no longer find the controller.
>
> Make MMC_SDRICOH_CS depend on CARDBUS.
>
> Signed-off-by: Ilpo J=C3=A4rvinen <ilpo.jarvinen@linux.intel.com>

Acked-by: Ulf Hansson <ulfh@kernel.org>

Kind regards
Uffe

> ---
> Cc: Ulf Hansson <ulfh@kernel.org>
> Cc: Sascha Sommer <saschasommer@freenet.de>
> Cc: Dominik Brodowski <linux@dominikbrodowski.net>
> Cc: linux-mmc@vger.kernel.org
>
>  drivers/mmc/host/Kconfig | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/mmc/host/Kconfig b/drivers/mmc/host/Kconfig
> index 79bfc425e7c7..6b18b66c10b4 100644
> --- a/drivers/mmc/host/Kconfig
> +++ b/drivers/mmc/host/Kconfig
> @@ -692,7 +692,7 @@ config MMC_SPI
>
>  config MMC_SDRICOH_CS
>         tristate "MMC/SD driver for Ricoh Bay1Controllers"
> -       depends on PCI && PCMCIA
> +       depends on PCI && PCMCIA && CARDBUS
>         help
>           Say Y here if your Notebook reports a Ricoh Bay1Controller PCMC=
IA
>           card whenever you insert a MMC or SD card into the card slot.
> --
> 2.47.3
>
