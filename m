Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546051;
	b=DvvlrJD5RGNIvEY1B5zGX3IDLfqA8pL7Immt0f2apbcyop3MZEH+zXGFtrEe7VXoPeYI
	 rEWGvhoD+IMB498vGOAgjp8bKV7v9jk55JKV+K2zqGb1w30GycUG7h1o7rEp1PBz6E/Tg
	 nC4NRuq3swM/i3nHfCLn76j6KPwSxMd7C3mFCMsTvCKEzs4ECpurAjPzUX+hhdiY1QBNa
	 Vbl/zXWAFVV55pWnat7TDW1LEUwoCaOl2cfupm922QiFcD8lROqyQ+upYqyKJVg1NQ+Uf
	 xjjGR9M63azJ+Yz6D0jg50Fq4y4oEbrgcVn79EjP2KBK51BFBlnY207ozmrCMDbS9Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+jGx5VVgUjev80xV9ArLZXenRhp0mPeaWIttFJBlqts=;
	b=R+78b/eO6LnnNTRYxUuaD0fenj7UCx+U+jnsQhG5kUYiB+cXcnQyleH+f3A1gSA+FvHu
	 pncU36XaOQLzTUZSZeh9M5SwpiyhlZzWFBl1MP7w0+oPYQlARW2veKSe0r7mhVpBcuGEZ
	 /kdrv6Wx3mv61jxCbhbIOMirZQPuYI6jDBw21kp+uRfjgo9blScADYN4idEdH64LOEFpb
	 vlySZBGkuz+SS2CfDkeZ9K75oPBOOElYzeuBMkUCWOGc4xjY0AobnZ9+d/Jg6hJCfewkI
	 2+NjlRUd6GSsr9c5oKsQb3d7IMN3V9TaVleWOlr8gNva1VJfuRVvF0xMmx2jU5Ai5hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=joZWF+EJ;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3915C606A683
	for <linux-pci@vger.kernel.org>; Tue, 29 Dec 2026 12:07:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3915C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=joZWF+EJ
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38acbc73b74so5977014eec.0
        for <linux-pci@vger.kernel.org>; Tue, 29 Dec 2026 04:07:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798546050; x=1799150850; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+jGx5VVgUjev80xV9ArLZXenRhp0mPeaWIttFJBlqts=;
        b=joZWF+EJE+gSE2bbEpRc7h2BAYMCVQrehHkJUFk0nEtt+Q3uUWIisadniMt3MtFol5
         nxAi6WIUyLAhc6H28ubxr/wXiROb+T1RxOYFn56P4mrZlljeV8lnCtvxzaNX0TPQGJM6
         LvTjsnYx9E6EunYReuQ9hBbooWXvi6oAHawwMheO6mlZs2iABjS3I9Ji/BN/7KyeNJJ8
         DXnfkz/HFsCdUB+a5/fpsxCbahU/iq5OIvOWNW7bMSv9m/fnR1MUrcjqUKyNLHFP1YOJ
         nNi/8Oa+RfTwdlQE+fKqzs9ftiGHT7OwNiB/drfjJ1RgHAM2/LP4Y1/iZPtqLfAcgwbz
         DHOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798546050; x=1799150850;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+jGx5VVgUjev80xV9ArLZXenRhp0mPeaWIttFJBlqts=;
        b=sZjIyoXPyLSsD2g0r73K+XH2hI5AD4Y+3IpJeL4u5pUzAVBia+MkDJQV99MXFpYqdX
         MKO8srwz/Xulq4tvPogkmIbDvfGOFVizd1vPjS1dW62y9OdszrnhWHo/NnyghPT3FX7v
         d364oXuHgWOHUTH+JjGV0PAGZ61htU3pXJAqsKDoiRyBKIlyR5f32h7r+H4RDPRKkdE6
         Rg2OL0HCQZlzHWZYF+vdcSF/24dpAresonzwwwHladYa5Vp75qFZZQOmguC5kPSc+fk/
         iloFKyTmjw8rz6qWSpSL9ZksWntp+Tzxl3ScBRlj0H1Lwe69/bIkNNGQaJ8vbPZ7XgzA
         XnsA==
X-Forwarded-Encrypted: i=1; AL+hErF511qBfGSKnksPaPBh8Bud52M2eBtc6eaPYyeVaXPyc9y74zQ74s+vT6nUUV822gvXBHjG2haQxaY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnt2fIzoc2vFuG0vn4oNNk1AVWmCbFEb6S8H3fjO0+MLTWtgW2
	YXGhwU9sdKx5WMm5QAoXDc5zf/htPdWYag+jTot75Lx/1I2A2pAI9f+L
X-Gm-Gg: AZFdTZfi3wHu+tjIa5Lzg0A/HzzAxnU3ul32pqaX32o1neqW3F2TWbNuxmgVVW3xN68
	GG8BRHsGlAaswbn8jgtLWHeZ8fsnJDx2MwtpSDrGWbfjDl3ZdmQWEdXPc+w0lYL6EQnCHKP6bTp
	sA2dZw2LbSUtoqtmxigas5wLGGie2FBACEttjJ4kxGk3q4sC68sylNv1Y2pRIoDYOB3aB0oN9E3
	YN8BHv48Ce/71hIzU9iGZ65PJ5a+CebzWT/oMlkWHHv5q0l1Zi2el9zhNZj5zQ9HqE1nEtu1Es6
	YQ2n683HfuyMCNxT5+ECYYKn2cXIGB55r5m5m1PHiDjHBzx3LeM523pgwaHZX7jD37XOxKu09pl
	nr2TTr4fkGkc/R8Np4iUwDMWgVMxgrNWS2wYUC9FR4kSMa6CcEXiQz9miYm5DsfyaQ6Id/mLSmi
	uLMX4GnbdtheGxdrQqkXwR2RfqC7FpHb6kASX/Fw6NnpTaCcUEZ5cmHxwYG1suqSjE6FkmhX+23
	vLyeOrpGHy0rAOJBKxWc6nrT0mqUJvqxLDc1unmtb+7Ofb2vG7T1klyOTR8CrCZNKOI3R568hpO
	vk/Qi4vHF0J6aTeB+KYF9mbhynnN9qTMfPGOSxzMvCaD+bQDJP7v1oYkbff2slCEijQ0C6BIi0N
	xsmTsg0r5tvpImTG4TsP1UKdoEDnsoV0FdoaaQF2i1tQr1WEuMcM2gQOzmDLrd5KyK58jCjvDmR
	2x4kocjP10XxyoMvWXVt07jvJPt3WpwFmG3Y/rrAR2WagnXY1/RgL8AEKRFE412VOt1MA1QJgTc
	wRo9B165D3yd/CsfUvxwC9vPKhEDhByqmOMbwj6mMZXYdztt1otUJQtJaixFq/6wcmVekm9b3tX
	FSRyODyp8O7Az3EM7A==
X-Received: by 2002:a05:693c:a78d:10b0:386:6685:1492 with SMTP id 5a478bee46e88-38ad4b009d1mr25241973eec.12.1798546050240;
        Tue, 29 Dec 2026 04:07:30 -0800 (PST)
Received: from apollo.localdomain ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm62599126eec.28.2026.12.29.04.07.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:07:29 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-pci@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-bluetooth@vger.kernel.org,
	devicetree@vger.kernel.org,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: Re: [PATCH v9 8/8] arm64: dts: qcom: monaco-arduino-monza: Add QCA2066 M.2 WiFi/BT support
Date: Tue, 29 Dec 2026 04:07:27 -0800
Message-ID: <20261229120727.1510528-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261123-monza-wireless-v9-8-450d7d764aea@oss.qualcomm.com>
References: <20261123-monza-wireless-v9-0-450d7d764aea@oss.qualcomm.com> <20261123-monza-wireless-v9-8-450d7d764aea@oss.qualcomm.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, Nov 23, 2026, Loic Poulain wrote:
> Add support for the QCA2066 (QCNFA765) WiFi/Bluetooth module on the
> Arduino VENTUNO Q board.

I tested this patch on an Arduino VENTUNO Q with qcom-next-7.4-rc4-20261213.

Without it the Wi-Fi card does not show up on the PCIe bus. With it
ath11k_pci probes, wlan0 comes up and a scan finds networks. Bluetooth
still works as well, hci0 is set up after the firmware download.

I only applied 8/8. The hci_qca patches (1, 2, 4, 5 and 6) do not apply to
that tree, so they are not covered by this test.

Tested-by: Khem Raj <khem.raj@oss.qualcomm.com>
