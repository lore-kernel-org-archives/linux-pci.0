Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.105
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765749;
	b=kdVNRCaKKA8SJ665k/d/wQZNKqdQ1yc7o/EXbbD146DXbZZpgnaoEiK2GVYpwJvdyQPh
	 bEEcFzwPqrK3ZFBi2xnhJTUmqzHsLUf877TTvbBI56bFEhXCYLgfhrEd1JJaiCfTVKx2d
	 A0wUnLpn+UrBo0DSCMDwuRKfHpb6QchEt0xdIxuOoXDZv2Jl5/R/oD3uld2eBUsy8ENVG
	 eCBPB8R6FRyfb66i47XrskPJEexxeQNfsWLij78CROmkxc9maeZBrZCOucBUvScDauy5Q
	 BQP1FYdSN7iPr6SZPeLrS+T3CHUhEQCWQMclsEMJKdtBBNmllS4TrIfx+7uh3bhu0Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765749;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=jJspxwmv6AjNf8OYJyjpucSu8ZCjWig0hqKGu4/798M=;
	b=CyYunNdknAc6+e2I2+6ZlS+klt77B4Eunxr9wMOkd2QviwYLi88xvfTQ8xsrOHZ7GtF5
	 2VgtqaLWjqd73i9Lxx8gZWgkVm3YKlcZ8uAb1G1rDFTUCKIuCFi0GdPSMkB+6gNUE2A2G
	 3SR/CPDnZdQNITbgZYUOOBfeX6dVa90eqgF/Mf0j0jq44Jy9MG0ZUzzC/gKNHyBY8mpaw
	 6s41VQNaWlTLMaMbIZJeqKEqPWe8csnMWLRcB0mC536gVTrtsBj3VwJpBOHmZk+iDqqbw
	 yfsavslytZt49K6LKvKFSJj1l3GnV7E9e9kIQNqXWe5drYEdXYEdeDMQJxKWBu02QgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ironrobin.net;
	spf=pass smtp.mailfrom=ironrobin.net;
	dkim=pass header.d=ironrobin.net header.i=@ironrobin.net header.a=rsa-sha256 header.s=protonmail3 header.b=BnYRfjTc;
	arc=none smtp.remote-ip=79.135.106.105
Received: from mail-106105.protonmail.ch (mail-106105.protonmail.ch [79.135.106.105])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C577F606A33B
	for <linux-pci@vger.kernel.org>; Tue,  8 Dec 2026 21:35:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C577F606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ironrobin.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ironrobin.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ironrobin.net header.i=@ironrobin.net header.a=rsa-sha256 header.s=protonmail3 header.b=BnYRfjTc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ironrobin.net;
	s=protonmail3; t=1796765745; x=1797024945;
	bh=jJspxwmv6AjNf8OYJyjpucSu8ZCjWig0hqKGu4/798M=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=BnYRfjTcekDW3ZtRwXXWg/9eAPmkumnl2QQw9+c5/kqlLgHjNmpJK0r1Uaor0u+Tx
	 AHkXqbKljJHYel63JND6UI0qCmi6eRqxoS+sCEzzUHrF3SpFNReZWdnTv+ciN0r4SC
	 HUR028KUi44af5Eybx0QjV+601xl1UJ5nwMa1i8efR1Pm7XQ/xIM8HMZmX9SwoGgsV
	 o89m7NELugIzydndbX3gV7SdA5UboTvnaIvNWAfsGeuKMg9pYq6hqZASHJw7jNe88k
	 akLqBXiEAQFp9DP0ahl9bkcpbvyejX48vOCNYeb7KI0+roqIYRncVlW8Nty5YN5a8m
	 YD/LXckNjZxsw==
Date: Tue, 08 Dec 2026 21:35:42 +0000
To: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
From: Alex Robinson <alex@ironrobin.net>
Cc: Steev Klimaszewski <threeway@gmail.com>, Jens Glathe <jens.glathe@oldschoolsolutions.biz>, Manivannan Sadhasivam <mani@kernel.org>, linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] PCI: Avoid bridge D3 on Qualcomm SC8280XP
Message-ID: <20261208213516.3216-2-alex@ironrobin.net>
In-Reply-To: <20261208213516.3216-1-alex@ironrobin.net>
References: <20261208213516.3216-1-alex@ironrobin.net>
Feedback-ID: 54785507:user:proton
X-Pm-Message-ID: bf00bc8fcd47638d1e6cd2a35b335ddbf6d4897a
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

Since commit d4c79b63d82d ("PCI: Allow D3 for native hotplug-capable
Root Ports on non-x86 platforms"), suspend entry crashes on Qualcomm
SC8280XP systems when a Root Port enters D3.

Keep PCI bridges in D0 on SC8280XP until the controller-specific issue
is understood and fixed.

Fixes: d4c79b63d82d ("PCI: Allow D3 for native hotplug-capable Root Ports o=
n non-x86 platforms")
Signed-off-by: Alex Robinson <alex@ironrobin.net>
---
 drivers/pci/pci.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 7c6f2aba81443dc4670b214d19c783d0e01aa38b..c540641cf706bb06655fb25965b=
6887e6bc881e5 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -3085,6 +3085,10 @@ bool pci_bridge_d3_possible(struct pci_dev *bridge)
 =09=09if (IS_ENABLED(CONFIG_X86) && bridge->is_pciehp)
 =09=09=09return false;
=20
+=09=09/* SC8280XP Root Ports crash the system when entering D3. */
+=09=09if (of_machine_is_compatible("qcom,sc8280xp"))
+=09=09=09return false;
+
 =09=09if (dmi_check_system(bridge_d3_blacklist))
 =09=09=09return false;
=20
--=20
2.55.0

