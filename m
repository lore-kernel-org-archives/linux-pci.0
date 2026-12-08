Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765746;
	b=Y0ipDTblYZAfH9k0WTbRTj5O2ipMRlGr5/PtWSr8O+4hqxYDjPDe77E+bjxzaaKpTPhL
	 5OO3e3sblDH3wlhwtYOHqdJgt/9zb3V2YfXJCE90MgmATBi2ixoK38i/2j0rmMNCg96zR
	 lVts8NeP7sNqhFMy5Zref1vr/nMPH6Oa2npyxbnFY52Jlb42warxoeXXya+3AoG6tGeEe
	 oI8Z4aDiy8CL0CFKOc662FewbeH0gjHMVt/qP7T9o089QWXxQ5RLce1NhjpkXyzPEkh3j
	 qrgM6uIATtgPv7L/j25mqxi3GmiKjvc12UaKFZ8hXXleiE9VwWCQtKd9TkwZRZICqhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765746;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=3ZynScYBMQcAOMmKx1IfunyLtC14wpvcSGvsodipZoo=;
	b=ph9IhgfQy99YEA4twHGgtYGOt01iZSONCRPZ7xCK7TLg/yX1N+rQsCKIphK0fTNrqWov
	 9HVVbTCYktIRU0FwkDPpCMNFVnFBOroiGd6b6wcrCq6pSMs609wPvpV19fGiGqWfYh1+G
	 yUUYGce51y2JL26YkHipgIVLwtxO2oGXYvLMVkjImaPb4iPcsqDuQZFlwI/HZQglak8MM
	 wtHAyPcL7AMOc0VT7SuBaGbvkTCQiJNBIkv7IOJle2m5oK188AV95UGpHsBaZ2Qbiz0Gy
	 KGNs7fMr91CX3SVhX6g8cBKNKYFpYiQQAs72WiJvBOyy34DADFIEyNcReyTjJoFNRnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ironrobin.net;
	spf=pass smtp.mailfrom=ironrobin.net;
	dkim=pass header.d=ironrobin.net header.i=@ironrobin.net header.a=rsa-sha256 header.s=protonmail3 header.b="E6RLIIQ/";
	arc=none smtp.remote-ip=79.135.106.24
Received: from mail-10624.protonmail.ch (mail-10624.protonmail.ch [79.135.106.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05641606A339;
	Tue,  8 Dec 2026 21:35:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05641606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ironrobin.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ironrobin.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ironrobin.net header.i=@ironrobin.net header.a=rsa-sha256 header.s=protonmail3 header.b=E6RLIIQ/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ironrobin.net;
	s=protonmail3; t=1796765742; x=1797024942;
	bh=3ZynScYBMQcAOMmKx1IfunyLtC14wpvcSGvsodipZoo=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=E6RLIIQ/uvKBfE9GmU/inONUaQhFL0B/QXyNPKrm9fdAuaAhd3mfojAXmsYD43slJ
	 BF2jK0SqUvFkj5XxkgJvkKdYk1/2LjYs3wFDvwWRslq0sGOKJhol5vDb+SgBbtEmij
	 D6pYyxZvugS7cpBA0Y+ozxt7dZTcZU0ssuIJYGQn7zCNVAZ8M2viyuCp6inn+hqf+e
	 oKlVm5xt7Fy9405xKFYC0S19wNNmO21nZFT6tUJE+pPhdSvSH+2oiNYacdTBQDLVLE
	 yEGDNKIif1YuYcMmaMc9h4VROfgb29qZeiTiPZt1gYrrdzz3WbvMi86DrTKXaIqeZV
	 K8Bzlm/POfZRQ==
Date: Tue, 08 Dec 2026 21:35:36 +0000
To: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
From: Alex Robinson <alex@ironrobin.net>
Cc: Steev Klimaszewski <threeway@gmail.com>, Jens Glathe <jens.glathe@oldschoolsolutions.biz>, Manivannan Sadhasivam <mani@kernel.org>, linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH 0/1] PCI: Avoid bridge D3 on Qualcomm SC8280XP
Message-ID: <20261208213516.3216-1-alex@ironrobin.net>
Feedback-ID: 54785507:user:proton
X-Pm-Message-ID: d862e62a97cc957274d0f9ef9cc9f0945b0c8fbb
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi all,

This patch works around a suspend-entry regression on Qualcomm SC8280XP
systems following commit d4c79b63d82d ("PCI: Allow D3 for native
hotplug-capable Root Ports on non-x86 platforms"). As described in the
patch, the system crashes when a Root Port enters D3 during suspend entry.

The change makes pci_bridge_d3_possible() return false on machines with
the "qcom,sc8280xp" compatible, keeping PCI bridges in D0 on those systems.
This is a platform-wide workaround rather than a controller-level fix;
the underlying issue still needs to be understood and addressed.

Thanks,
Alex

Alex Robinson (1):
  PCI: Avoid bridge D3 on Qualcomm SC8280XP

 drivers/pci/pci.c | 4 ++++
 1 file changed, 4 insertions(+)

