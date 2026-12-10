Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796909673;
	b=m7hrFvCK6ges4ELFl2REQigkdGcbbZiaSHHOgqIRcsjk6wHyau2ViOCu662I0qHgYsSo
	 g15AtgeRlODQWS7+f41E6kohPTv+2Dzibsrv73ggSJElvuZ4Irn8koFhyhxY4sLdgr6wh
	 ujGvutvOy7sG6rhd0N0UDZy6VbeykiHugufJeEnqUBN3Qq3KSxGNxGiYsNTM9Yv/diPwj
	 kQ+gKqTlOWCwcp2H9MS736EtRqvS43GOYW1bmgr8g6DElri7YvJTTmprHln3Yy7G/PsYi
	 opLSz4fNUY8wQVZdsgXQ5K6fblgfHIG8EmqNo+SpKN/0+5iiEZ2CI+fm6RcnLIy9n4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909673;
	h=Received:MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:
	 From:To:Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=nO8nHVwe5EABs091oCkEE+jdx79sgWg4jMHxwSAyjaU=;
	b=rS6/f6rGkbBq6jsPGtp1/p3pqhRK2t7b/Sc+s88nI+IpBDKwVUqVkWHgE8Dd9mgNfhmK
	 GQvyjEVauWd4VNAeOcdfNI7ydRGUCeYCpSMWbf0UeioBSwnygTpS3x/R46e3zlkgyQ9NV
	 gE0gMWFJvs0IfcIXImSD0w1IsJUT/YzIA/QiFMMI77h8boUJfSdp8RUVIxKUIj4XR3ADA
	 9Xe6Dn1/G/yhTuFcr55xUU/JFth2LfSaNWzjhAr3NVmjQviEr4R4cFlPtnI+TcwCXFnBF
	 lRnEihfhrteBJOkCgbQ/SkPizgHSU/iOAYgT519+WnJqOduoZh3etueLcNtQ7+QbEKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 283AE606A325;
	Thu, 10 Dec 2026 13:34:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BC511F00A04;
	Thu, 10 Dec 2026 13:34:31 +0000 (UTC)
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
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 7/7] PCI: rzg3s-host: Fix NVMe resume errors after
 s2idle
From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
To: sashiko-reviews@lists.linux.dev
Cc: Claudiu Beznea <claudiu.beznea@kernel.org>, linux-pci@vger.kernel.org, 
 wsa+renesas@sang-engineering.com
In-Reply-To: <sashiko-outbox-257430@kernel.org>
References: <20261208201605.4099948-1-claudiu.beznea@kernel.org>
 <20261208201605.4099948-8-claudiu.beznea@kernel.org>
 <sashiko-outbox-257430@kernel.org>
Date: Thu, 10 Dec 2026 19:04:16 +0530
Message-Id: <179690965659.82809.11365940532098330628.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=415;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=W4f+uuNKyizsl5amY6Fw3TQ+HE3GEezoKSw6FGaCO4Y=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrGqpc9fCBg8wUB6Y4RlUVdBYC/rkIeDdRR5Q+z
 uA42Wpj6eKJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCaxqqXAAKCRBVnxHm/pHO
 9YcoB/0cWGMdXv4upQXbWGC6eCgt45A8jbn0J9Sv4fQQ1kV0uxlw+rPivJ4fq0XuBW+TAWIkzf9
 /XFrGv4FZCBOMwZSvJcyt5ZNktH+ohV4uxqfM8jUh2JmoPIETj769bHgxsT0rPyf2hJOg66wxaO
 LvtFPD+5Po/cPJ8hB9gV+8XlAJU258je8OBfkrv6fk948QZ63Z4GUFzkHnbvKJWPl8PWcBdtb5N
 vh3fs8sguFaqfzBbUBxvCe76wnpXukquMmv0+fF/7/UORKLvZqxh3TK256tq6VP2Km+hlNz8P03
 4nqqnqn0H2JhBLpu3Ve9MjaKcxrN4H5ayJWAJtC24if4kIi7
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008

On 2026-12-08 20:38 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] PCI: rzg3s-host: s2idle awake path triggers MSTOP in
>   rzg2l_cpg_resume()
> - [Medium] PCI: rzg3s-host: s2idle awake path runs before
>   host->suspended check

Please take a look at these issues. I'll apply the rest of the patches.

- Mani


