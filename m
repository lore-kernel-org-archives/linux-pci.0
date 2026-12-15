Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379181;
	b=aiHqONxhCq9HzXUiweYZFNu1zhsQbQAjtjpr4g7epS7Hypu5qnLJ6UYgA2ydsRLdKTtQ
	 a5aaP9GsjQuzfHKx1kA8fDRPusbz5WAhkaB41r6ty4uA1vSY8Uhy4INVxoLMSMkGkM5X/
	 eHadLXQzTcpnMa3e5hXHzRWSgtw+6RWfJc/knzaCFBZHXxhMSNkESguLhhBpATrUecbNb
	 a+/8WtcqJ8t2WA8R9aHCYVxSA4oAmJFQ62lxdZSTmCn0eX+giLC2jXANBmQZeFr0raAz7
	 3vBPof9seAc1x1SP3GyTu2u3GlTxr6D4tADe53OOcI1PzP94pKaK2+Hpn+CuxwBaHxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379181;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=o7alN0IxsuuY988OpzarXv8z1FbsqmxfMmeXxruy/O8=;
	b=qigsak1GahKiPqb3tpS4giP7NiH9qqD0B+o/z6P+GQfa7EmLgg8MXMyIlAj4lWIprIvB
	 NvfTBeiX0t0R4CiCFRg7Ay7xU71YZizXX9ZWAlp/z3KCm1AINqK34s2fJUuk2edugk5f+
	 Jwtlzw2a5EM791Yn3qa7Km2GwOUdzo+V3pazy6gMQuJGhG0T+x7G8nVdTcNbEsLseL3RJ
	 rcqqlguuBEHkM3Xl9Nh9StY4hzEfSw1V3g4P8aWqGYQVyW+tFhwbF9b4tCi1RIgdziDTS
	 nNd3G3AOADdUvCUAxhpAvR5hOd/iaXSo8nkajxU9FPfiO0VM2ai4ajR+pmEHUhXvW6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZjTS6jjm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A676A606A31D;
	Tue, 15 Dec 2026 23:59:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZjTS6jjm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA0261F00936;
	Tue, 15 Dec 2026 23:59:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797379181;
	bh=o7alN0IxsuuY988OpzarXv8z1FbsqmxfMmeXxruy/O8=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=ZjTS6jjmcwZehK/RgnFfog731+BAxHKRcvJRoV8oE8wYt4YrH0qoENEYMUZczfroq
	 A0Io9sopzWGrwtCa6h47HlHIHc5JmTfS5cYhehCdYf8ecKjHMWsWAMKpUuzauljgXL
	 aOUKo4R84JgwnHdcvl0iXg9Qd/ximVc7jkEGQafWMSWgfvUElk8CXG840qtHzuqcl3
	 ATXTY3Ioyp+q+Vf8crlMynEtspH+ItZJcNSTuRPh/WEdHsP3nN1AfE3Lcg2fFjR4S8
	 METlndM1yRcRyyQXaOJaQHQp5zKmEmAT3IQV1by2m1WAoRIppxDpVWUo4UpUDGaCKh
	 iYhG5MC37zOxQ==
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
Subject: Re: [PATCH v2 01/18] liveupdate: Export symbols needed by modules
From: Pasha Tatashin <tatashin@kernel.org>
To: David Matlack <dmatlack@google.com>
Cc: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-pci@vger.kernel.org, linux-riscv@lists.infradead.org, 
 liveupdate@lists.linux.dev, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Alex Williamson <alex@shazbot.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 Jacob Pan <jacob.pan@linux.microsoft.com>, Jason Gunthorpe <jgg@nvidia.com>, 
 Jordan Richards <jordanrichards@google.com>, 
 Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>, 
 Mike Rapoport <rppt@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Parav Pandit <parav@nvidia.com>, Pasha Tatashin <tatashin@kernel.org>, 
 Paul Walmsley <pjw@kernel.org>, Pranjal Shrivastava <praan@google.com>, 
 Pratyush Yadav <pratyush@kernel.org>, 
 Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <shuah@kernel.org>, 
 Vipin Sharma <vipinsh@google.com>
In-Reply-To: <20261214182938.3188494-2-dmatlack@google.com>
References: <20261214182938.3188494-1-dmatlack@google.com>
 <20261214182938.3188494-2-dmatlack@google.com>
Date: Tue, 15 Dec 2026 18:59:32 -0500
Message-Id: <179737917280.3358903.16972352049890677986.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=312; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=ASWbGWTTYdL03ubBMp2buvaP48Dp9c8QHzlE+zAdwac=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrIdRpAZZLVi8BWV3OmsFGy6uI1VrnSCWxlLFim
 +kuHGpYACGJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCayHUaQAKCRC7dyhM23N6
 3pi0D/9v8Tdy7FMOpudCYwRGx1DMBLJjWb9To4chB7gnF/Wc9P5u3AGSTOJJCgR3meef4clAyWB
 z6cw2cE927c5TSfFHx14BDS8cI9mrL3GBc5Elg6kNo5wUuu7cCzMXj/jzVpHKMCcU80G6xUpOA0
 VmMNOcnr2xXz4hxkrWmlt3vKwmRecVdgN5xkaQhN7MOjjE5GCdctXjINlBCwG3GVkFr6q2LPQaZ
 dm+UEALkeAMmPT9cOIwOvG2vCVGlhJFMDJy6HLXYdDu2OreMnCgCkVIsn6Wl9AYsHEhckUSWDyD
 xsVbK1MVl2IcsJprjDYsrOTtsZwrxToN+lUJjjLm38Qddbakl2eR8lJiJORjyUqxR+khbQys/s5
 NijOKp8B9HQyQmiofMJnA7tsF0yRxuMY/oSzNtt7Z/c3XgGXWep6q9hcX8hcnjjqy0W58uw/J8r
 eHoqX1COecbOO9jAVJja68CMu3zc1DJYrng5RAQwNbMLBkq01KpmbXcwcXBTLfMKjkL6RJ8ZzHR
 6ZbMLpaQPVK8Oy76vTojZ70SRAuVxj2L9rv2uofqwO+sxCN4zc68S6bXauygGVAUzGLsqll3Xf/
 Kd4d78CDig9a0MLGJUA3ZQHzXNf5A8emeGPFDR3UlbZ49F4Myj0T8aFN8uqDhqMeB5MMugmN7Sb
 q631D/scqjuyDPQ==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

On Mon, 14 Dec 2026 18:29:20 +0000, David Matlack <dmatlack@google.com> wrote:
> Export liveupdate_register_file_handler() and
> liveupdate_unregister_file_handler() so that drivers built as modules
> can register Live Update file handlers.

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha

