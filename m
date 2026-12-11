Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989821;
	b=uQHkYFOadBSY+CAUlswy4i7b3PIo18UXdqwF9kcTVHBYOu+KZHx7KgWhR5S+3Df126Se
	 dyzXOa/MAh/uOMAeMe5kFqkbqVb2tVxAfspa4HM+Q4G4NwY7whw8WFOqE4GI+SKDhSlWq
	 k6Oyo104lhpXDt4qIxA9YCk8kbd7ASxy5+2yCsdhPXN/xd2+LtxVIHKYAB0lLM7F7W4X+
	 IT8ZTbNgY6MNlbWM5y/NNxXCyCCJyuqoLHKCTWJJGsVVrkGwiN0lkhXriJJkGotcojOdX
	 eCYOGRnw7mYEnEcTZpOidgt2TTMKrPDn7K56Rwe8Xh1t75muFZB+NvkRnAp2e4jy+fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989821;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=T66kYURnXcP8iQkIQNlhl6aURI/ibw3h1i2vngEG/lI=;
	b=a75vABr0FYIIhrIq7EsrvCADtNfFU8jR3jstrIyey/r+dgN1plK8lzJO0lX74rVnKNj+
	 tvXeG8Al4h0TOW6JQlz548sz7n/AS1eVda9PavPJ2ZEm0NHBoLDf2Cy7fS0ft04H7N3y8
	 rFzPXbCpSRTQ/cddCJSqdShaW8qtSBVuEJFquPu9k9QH6v9LrFigPJWyJClAeZiARCVAX
	 S3WLANHqPAy6FJj+umGTibuHYlBnpFs0PW/awF4HXDeAbpFHsTlkJ1DP2ThqrD11P6ovk
	 xa5m/FQ5YiTDYnx350ARf02Eeo4XQD2BpKGLzWuDIhjOh/jZiAG8fiNcK+ph2iuuDZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oldschoolsolutions.biz;
	spf=pass smtp.mailfrom=oldschoolsolutions.biz;
	dkim=pass header.d=oldschoolsolutions.biz header.i=jens.glathe@oldschoolsolutions.biz header.a=rsa-sha256 header.s=s1-ionos header.b=mUw+5EEO;
	arc=none smtp.remote-ip=212.227.17.10
Received: from mout.kundenserver.de (mout.kundenserver.de [212.227.17.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A272D606A335
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 11:50:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A272D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oldschoolsolutions.biz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oldschoolsolutions.biz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=oldschoolsolutions.biz header.i=jens.glathe@oldschoolsolutions.biz header.a=rsa-sha256 header.s=s1-ionos header.b=mUw+5EEO
DKIM2-Signature:  i=1; m=1; t=1796989818;
 mf=PGplbnMuZ2xhdGhlQG9sZHNjaG9vbHNvbHV0aW9ucy5iaXo+;
 rt=PGxpbnV4LXBjaUB2Z2VyLmtlcm5lbC5vcmc+;
 d=oldschoolsolutions.biz;
 s=s1-ionos:rsa-sha256:o7tJcj89ComN+k5phc1v2cdn2cYk
   iD2yTvkHDlzP4Gp5dW1Bl1A6T0svUFTSqKZUFGxdBGIIZ+1Hj+EQv1BoIUNNXDEtCNNMMpZv9s3
   1p54IsmLN+v+Kdm+7KVL0BZ0JkIjWX5dtgE+Ew714+k4OERJ0EfuaRjlPgzfD4YEyFVmCTc8MwH
   MqCQrlCkZBY3oB7FwPloD2aagrsGl71TSA6+PDJMsZ1EXr2Xq57zD0/+XJnCP6/fCvPJLPoHzs6
   9JpiwksaJdTsb9LhmsNkNUouT1sQV0UXB5MSXuF9AYOxnWng5/H0q/lsGbKj4UxuSw2mrASExa6
   rcW1ZCKtYKo6lw==;
Message-Instance:  m=1;
 h=sha256:
   0SRUNYcm+FpPWta/5vX/0I7fPtmuzkwARk2vftoIZoA=:
   T66kYURnXcP8iQkIQNlhl6aURI/ibw3h1i2vngEG/lI=,
  sha512:
   2SKPRewHa/H/9ooSewnGwGQYw/jSFitDQtokUoHzG7ZfA+UPzLjiL2CAnL58/AbrsVaNml5OEvxh/KAuwMR+Dg==:
   Oy6RNxkkfZ7FBCVcjD3Pbst6vEquSOID3x9omO6Fo+jcR2FoACQnW05SJbbjdiRD1ERoPUO4WLSgv13riaLlPA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=oldschoolsolutions.biz; s=s1-ionos; t=1796989785; x=1797594585;
	i=jens.glathe@oldschoolsolutions.biz;
	bh=T66kYURnXcP8iQkIQNlhl6aURI/ibw3h1i2vngEG/lI=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=mUw+5EEOu4wj46j5TF4PNztZaQ7S1o6Fwdl2bZT+6qyEgYX8/ya5TVTFZzSVcBps
	 ja8L1St/Y7gUGioKyfu+lBGTPOWF/P4eFrpk0sM3o4+/hPGKm62azWmDF5EP7swPc
	 2/jMKpCbc3VRn8id9kk2f8dcgxsrtcq1nmEKMht/BHhYfmt228jpvjx/cPygG0j6j
	 5kr0ya0oBZ7XpZJFZOclmqbrmarOCvR5LfJlsuTFXPosQIGkeiJDTGgfRxIxFLINy
	 mcwvEzpP044E20LBHKfp0QPkKrFgIB79jgmjEXugbwuYO0/ypd1tljp+PVJXX6ju1
	 7IQN44PwV3Cs5IkcMg==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue106
 [212.227.15.183]) with ESMTPSA (Nemesis) id 1N7hrw-1yWPF43vH8-014oh5; Fri, 11
 Dec 2026 12:49:45 +0100
Message-ID: <223af000-d87f-439a-8db6-4341a6e2b4a8@oldschoolsolutions.biz>
Date: Fri, 11 Dec 2026 12:49:43 +0100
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
Subject: Re: [PATCH] PCI: Avoid bridge D3 on Qualcomm SC8280XP
To: sophon@radxa.com, Alex Robinson <alex@ironrobin.net>,
 Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Cc: Steev Klimaszewski <threeway@gmail.com>,
 Manivannan Sadhasivam <mani@kernel.org>, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261208213516.3216-1-alex@ironrobin.net>
 <20261208213516.3216-2-alex@ironrobin.net>
 <4CC29CA25B115432+4dffed77-f546-45e1-b801-ec44dd1ceb27@radxa.com>
 <2b5f95dc-2a58-416e-9e8f-492f36699cd6@oldschoolsolutions.biz>
 <065E07ECC0CCDED5+d5de9df7-e6e3-43fa-9db4-aade09096e22@radxa.com>
Content-Language: en-US
From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
In-Reply-To: <065E07ECC0CCDED5+d5de9df7-e6e3-43fa-9db4-aade09096e22@radxa.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:aIMSG/GQhyKKClK5tpm8KihU8YhEVFWdhFsGplGtgJNLke9XGWd
 HhkVOp1fYvnNEQEgXhOk2vGIc5bJpE8/o9glUQalR0rBgaTtRI9HuYSkgN/zhsfmZ+FL7iE
 i6X5yHYTGz/pLDNXhh1s+QvTqiOT6mHmor7xOst/eQWp4m5JoPwcKAqayn51NKEvGnPUMDv
 +mIIu0bq8mqDhWqkNO2uQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:SaM2HxxpC2I=;ekfsHWf82GFMAQOT4kWTc8F84y0
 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

Hi Xilin,

On 12/9/26 16:45, Xilin Wu wrote:
> I took a quick look at your tree, and I think some patches are=20
> incorrect. Could you try my tree here with minimal addtional patches=20
> if possible?
>
> https://github.com/strongtz/linux-radxa-qcom/commits/sleep/cxsd-7.3.6/
>

thanks for looking into this. Since you're working from the
documentation, I'd prefer your approach over a platform quirk.

I tested it on the ThinkPad X13s (7.3.8 base), with Clover's
quirk reverted and these on top:

 =C2=A0 PCI: host-common: Fix early bus-walk exit in d3cold_possible()
 =C2=A0 PCI: qcom: Skip ASPM enablement walk on resume
 =C2=A0 PCI: host-common: Ignore bridges when looking for wakeup devices
 =C2=A0 PCI: qcom: Resume the controllers asynchronously
 =C2=A0 interconnect: qcom: sc8280xp: Keep CN1 and PCI0 alive in the wake =
set

The Root Ports enter D3hot, all three hosts take the D3cold path
in suspend_noirq, and the links retrain on resume. I also ran a
10 h s2idle test with the PCIe GDSCs allowed to power off
(PWRSTS_OFF_ON) and saw no crash, abort, or reset (resume in
~2.5 s). So on the X13s, the bridge-D3 quirk isn't needed with
this stack.

Two notes: 1c00000 still logs "Timeout waiting for L2 entry" on the
way down (unrelated to the quirk), and the X13s still does not
enter AOSD/CXSD yet even with the PCIe GDSCs powering off and all
APPS sleep votes clean.

Best regards,
Jens
