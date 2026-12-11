Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.117
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991544;
	b=LxdxwweOHUha2jC6J4F2mAOrWDLLgQrfNRtSPUVRwauvpIPLILjlIuuPfpoYaVx6WzFk
	 9KyazFKQKs5tuJ6yep3LvgI5dwQ2TigXOzHJg6cN3iQpftGQWnaX1zerlHgZrLQv4rJc2
	 rkwXwV8zNEi5C6CqoB1X9SVEUI/QCwU9r0S6NnCybzHXrOzdAziD20C0VVl+rrM/i7xfW
	 db0KpZsD2VFylAhdMuSMUIm3Me8b/qhxQdPX9pdodAQ2loaZL8ZB9XyY9WPyQKVidVl/x
	 96yMXrOf4GuKU+1CHNsXi/STpFFP3plBrvacfBrJ/xxloW2HfwIW7E4U27WOiommfjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991544;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=jYV9Ix5Pf8CxsEU+kq1657lPpql98U3yRZh852JblPI=;
	b=j2o931IpMdWiR7VrbcgHc3shklLHlcbStCUvcOIpLLkJ6cCietBVJuJJXUlsYmKFHw9g
	 8HbBTEnVe/Fg3d1I1eMdA+m1Hq35zMgbU9KmZ2siGrpHEYFNwiEX1BDKKVPWZGfYRoi4O
	 Jmi/AshcG+DmMKiMIfFYfEAFlWmymZWyRuQvMjncVo7obKKItd6Pb9udvp/3xB4QAYT+L
	 hmR+mjXICOK98cT1OQVnUuiB+M6gmj28jSRgrUrHKvzYgsS7gkgnWUNChnO/KXpNkJMhh
	 RpksUrg1g1xGpB5113UOxXQKD6pOa6fmzS9K+uX/uAWEWaejidV3X2Pir6BsIj9yJdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dawidwrobel.com;
	spf=pass smtp.mailfrom=dawidwrobel.com;
	arc=none smtp.remote-ip=109.224.244.117
Received: from mail-244117.protonmail.ch (mail-244117.protonmail.ch [109.224.244.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93323606A336
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 12:18:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93323606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dawidwrobel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dawidwrobel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dawidwrobel.com;
	s=protonmail2; t=1796991534; x=1797250734;
	bh=jYV9Ix5Pf8CxsEU+kq1657lPpql98U3yRZh852JblPI=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=Ibc65s6LoTK+S2kmDqjcZTxJFlQf02fir8xvcNUKaxmuvYW7MLa9chrjMsCXYGnmr
	 0fpPbxbfBJGEbj6+grIyg1q5ADnHOHA56lgjorzuWQ4o7+Au0Pb2fxneNelaJu5T9C
	 8jAuzvGnzuJrsa8aDzbOeDuH2AfLcIo+AeaWSSrXMkzuDqEEoMy+deK2CLVssg+QUW
	 FOvptfEvRqAflgjr8508VDHDts23bySdqtUHrrxIGNk4HAK1B6qORUo1moCZhaCrtS
	 0cwlH7iwIIi0jzWNqizGDLvnDp0P0FYE3oquY1dkn3nZ5WvSmueaWolkpwO4Eziwkf
	 +toQmqa9myr6g==
Date: Fri, 11 Dec 2026 12:18:49 +0000
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Manivannan Sadhasivam <mani@kernel.org>, Jeff Hugo <jeff.hugo@oss.qualcomm.com>, Bjorn Helgaas <bhelgaas@google.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Abel Vesa <abelvesa@kernel.org>
From: Dawid Wrobel <me@dawidwrobel.com>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>, Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>, Kishore Batta <kishore.batta@oss.qualcomm.com>, Lorenzo Pieralisi <lpieralisi@kernel.org>, =?utf-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, Johan Hovold <johan@kernel.org>, Chris Lew <christopher.lew@oss.qualcomm.com>, Daniel J Blueman <daniel@quora.org>, Sergey Ryazanov <ryazanov.s.a@gmail.com>, Johannes Berg <johannes@sipsolutions.net>, mhi@lists.linux.dev, linux-arm-msm@vger.kernel.org, linux-pci@vger.kernel.org, linux-pm@vger.kernel.org, devicetree@vger.kernel.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC 2/7] bus: mhi: host: pci_generic: add a DT-selected flashless SDX55M profile
Message-ID: <f950efeb-168f-4808-a854-f2912bffc92f@dawidwrobel.com>
In-Reply-To: <47579ba0-0048-4549-822d-688b9a8da106@oss.qualcomm.com>
References: <20261211-work-sdx55m-rfc-b4-v1-0-760486466777@dawidwrobel.com> <20261211-work-sdx55m-rfc-b4-v1-2-760486466777@dawidwrobel.com> <47579ba0-0048-4549-822d-688b9a8da106@oss.qualcomm.com>
Feedback-ID: 173987960:user:proton
X-Pm-Message-ID: dc1f401f9b4404e525fc0642f64875b5b047e29c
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

On 11.12.2026 11:31, Konrad Dybcio wrote:

> Can we not discern them by the fact that the flashless one requests
> more images then? (i.e. runtime detection, no dt flag)

I think we learn about that too late, i.e. it shows its flashless nature
after sbl1, when it sends a Sahara HELLO, but for that to happen,
pci_generic first needs to set the SAHARA channels, etc.

--=20
Regards,
Dawid

