Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934718;
	b=k6ul9/4hzaBkBPsSZ0M7wkKN7IQamhF3pGSSXbhMqm2aSoadI+0Wlx4EEt8FIex0NHc+
	 uReEhZ8IMxVx6xvf0K+fzb1cUtXU8tgoDgQoaZ4ad79Zg2mUqmX20d2lbiU7k+SzdkyZp
	 wLVsp6e3RVOa00fd+kL8YW+tEyyPhnGjEDd679OA+EvfdpWo1393fSZune1DB6ckWpjdw
	 a7o5Y7zrFli5+IPdrX+5Bewqa00egqwRcMyeNogORUMg286ge+0TVhjPT2qOJ/eTHyYrT
	 BekCqGOTE01Xrs5RSk6XBUAKc2IFP8OFjGNhoOamC6tOkyPmEApUp4JjkAvTJVv6bPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934718;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=RYGdhteVNkpy/OPkmJ+negu335EaPaPSjxitKJFNtuE=;
	b=qlT8NBEUenQjJbjUf2KNa+Gyacu4YBXadH3o5bvKXlfj/b/9rVOkuqEoB8R+3NnUU2Ov
	 MJIdYeK2xmZYuDXzLmklJcF2giC7MNnefkqZ26YT26KH8Ho3eGL1y/xg/NyTOQN0D0DcB
	 jJPz9Jb3y6Io42vK51R/wswP6iy93s0yeM8Ta+CtCPoTNSHgrQ33WhcUU/AkgewWRQ4zJ
	 oCMo4+YY9Gpvn+WC1VeF8EaM9shsB+DKLlmsEQ52LFESZQejqPiF4LmL4tX/rFVMaOBlg
	 o3ej2lph8fkrmB4JDy++uRvjVUyNp5MZQd1mbKfV5cghlXCNLDPIdUrbU6ipiBbHvmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9C78606A683
	for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 10:18:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9C78606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso552274f8f.1
        for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 02:18:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797934716; x=1798539516;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RYGdhteVNkpy/OPkmJ+negu335EaPaPSjxitKJFNtuE=;
        b=224Vrle6cyxl/oX4LNRkx6zlxbC4xxliPI9IUDKH6sQJVOVQnIFzOU6EDo5ChWzYGq
         s9medScVotBu4HdEYztLVAdotKE2XpK5ov57m2PZ/ZHVfbqpJerR9Rqpx68e3vbijx1l
         YexYycZw0XsipA9mhpUGCvpwwxpBgNpX/sQS9qhr538BxWxqu6RERkh+iDApqmbPzTvk
         9JqY1eVuJaSHG3VeGwFMmLflLMQijUBVAH3HmkYLrh3mAL3q2lk+WEAQiPERaAftWNPM
         pPBP+rZGUCkqSHyFce7UsvJRsJzOO2RbwuQy1f+PxSepL83r31qjkxGBE7Pktz0nJu18
         cz+g==
X-Forwarded-Encrypted: i=1; AL+hErED2O784tHAq6ajsLWs5Qu+58KjsSvByjzZalP3/lGbVKM8jtu1PoYahA2uHip2So5FPw1Yg3VJYVQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEA1zz/8nQBYtZ4PvYzEiEQzRRfWLaiqjWTcUYHZJdcS+DDHG4C
	JoFgXcX4GYMirXmYE2vMSLDexVLTbR9S2rtjQDr+rvHj5RU/D0yGG3Ex
X-Gm-Gg: AZFdTZfxvAjAT7GycbpbOwy/ihN7WM2bmqC56wh38H1vw52UNzY+xDKoSwQP56mconY
	jfIAUqaJWAZcmOCCiUOBU9VmNNIqz7jCM7+YJUom0t/HuFqt3q/xy1we6fNGCiTs/du85RUNSor
	6iaJeshtVhTmyLlG0idVfj+EJQkXw3oessXx3Kj9FWNQB6e6i6UKS4j34ZPEwzuNgy4ov5bN5qM
	cuoemRaJ4ze6dEKuKjpW1iU+H8f75jEYtpgyv4o14ox2I+fN3rY3v4Lgtjr0Tfd1jspaIUgfk90
	zStJiplgaL1rWB8Am1vzbHy8rKbti/lOHvfbjg2hv6m30lhIJAXf6sGLV7wjW3DS/wAnsmp8SNy
	0fRlkdK/8Z7GMWuIbpVhmLG0HfxyrXmwBs78UYmlp1yWMmjSRUc5ofYKva33Ktf719fdNmzB4nc
	b9KGe0/WB/uFFQdAWTArWfQOwuK4yQ1lSdPcjZM37t/EWGzRhGVXwuTM8IVH9Zawuc6BS2Urg8H
	sHYg0XQArlNQxIHPVszxPRTU9lClRXwg/G3JAmnXGTFLLstP6RC53I01IVBXZgXY/mdIxwY1SU0
	QqQ+giganlhKpIJBNhQtQgp0bZGdDOFbbn0YGMpV+1jYnFL/r/R/k9Yi997UsF2tK2eK4gygv3G
	/JU/8o8xpudEQJCxJ6Z8MXEe3tZQBaC06ze5QY5aGQT1C6Q==
X-Received: by 2002:a05:600c:c4ac:b0:4bd:97b3:51e6 with SMTP id 5b1f17b1804b1-4bdcf8f8c55mr29308755e9.35.1797934715910;
        Tue, 22 Dec 2026 02:18:35 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8187493sm5663068f8f.33.2026.12.22.02.18.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:18:35 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Igor Velkov <iav@iav.lv>
Cc: Yue Wang <yue.wang@Amlogic.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Hanjie Lin <hanjie.lin@amlogic.com>,
	Jingoo Han <jingoohan1@gmail.com>,
	Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	linux-pci@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 0/2] PCI: dwc: meson: Raise N_FTS and advertise the matching L0s exit latency
Date: Tue, 22 Dec 2026 10:18:33 +0000
Message-ID: <20261222101833.543058-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222-b4-pci-meson-n-fts-v3-0-5f84858b41d5@iav.lv>
References: <20261222-b4-pci-meson-n-fts-v3-0-5f84858b41d5@iav.lv>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Igor,

On 22/12/26 05:04, Igor Velkov wrote:
> Tested on one board with one endpoint, at 5 GT/s only.  I have no G12A,
> G12B or AXG board to try it on.  If you have one and see a device drop
> off the link with ASPM on, please try this series.

I tested v3 on a Khadas VIM4 (Amlogic T7), with the T7 PCIe support I
am preparing and a Samsung PM951 NVMe at 5 GT/s x1. The PM951 supports
only ASPM L1, so this does not cover the L0s case, but I see no
regression:

- PORT_AFR reads 0x1b2cff00 and GEN2_CTRL 0x000001ff. As on your SM1,
  the common clock N_FTS field (bits 23:16) stays at 44.
- The Root Port advertises an L0s exit latency of more than 4 us.
- Link up at Gen2 x1 with ASPM L1. 427 random reads with pauses, a
  1 GiB sequential read, 10 NVMe rebinds and 3 suspend cycles
  (pm_test=platform) give no error, and the AER counters stay at 0.
  Read speed is the same as before the series.

The T7 support needs its own match data, so I will rebase it on your
series and give the T7 entry the same N_FTS and latency values.

Tested-by: Lucas Tanure <tanure@linux.com> # T7 (VIM4), NVMe, ASPM L1 only

Thanks,
Lucas
