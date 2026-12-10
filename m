Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906950;
	b=PYd3PPFrZct9fdupRNz+Cp06gjYyw6udlrcm0XbGnSJONq0r+lEr5w3z0EM2XGYdMk8g
	 HMyq196mh/8Xi+S5Ellg3v0lOmfAQD7JOJNLWGXoA1TxK0ACtC61Wt1YK1A2GOprSrz91
	 SnWIkAiB9+S2S2UB6k8mNXAtt+rxg4lWq4ZfGLfnS4uPUm2ftvEl+8sPX7zHXOyjRc0Tl
	 oUbhKDFosAgpkVJwDicd8hwcFynVzCxINhOQSqyCqmo1EQNdCcPqdoomV3k1l6r+dQs9U
	 4ullDjuUh7IpvozentIzYbz8kKfbxCN0YfJwbLJ5/0wauw0uagBd4q4USxhN/kA+CJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906950;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=Pe3HCvv0kFcuJq5xSEecm51jUWzJpx8GeS6WYRXvtb0=;
	b=xd8QuBvgjOUwTHO91wrkeDIMddgmGSz9EKy2L66K09BdXhbrW/fqf7tvpo7dsIm5m9B6
	 ACUphnCRawO32eSgLNqXXvm9TK8+AtkiZgNasBZxdI/AcB+szLIHYxOz5yD3MwWlQZidk
	 PhuQQbio5U7pHWxKz4X+NSQ5WSdB6JcQVYj9h57PMaJC8UvW0Bm8bm0mhWwCoYkEX0adU
	 v8ibq4OHPDIE3q59TWLLA+XCGNHa0k4ibcqssU1lG2yACuFX3XwhQ/jHPbksTzNUQp9QR
	 IyGfW/FA9tV4SqLIqR0TEsrSDKYIUM8Kj084bHmDyM9Dm0+hko+67tVvskAc9C1aRZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=GLMmx74E;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DB14606A325;
	Thu, 10 Dec 2026 12:49:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DB14606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=GLMmx74E
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7076b66d5;
	Thu, 10 Dec 2026 20:49:03 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: manivannan.sadhasivam@oss.qualcomm.com
Cc: yue.wang@Amlogic.com,
	lpieralisi@kernel.org,
	kwilczynski@kernel.org,
	robh@kernel.org,
	bhelgaas@google.com,
	neil.armstrong@linaro.org,
	khilman@baylibre.com,
	jbrunet@baylibre.com,
	martin.blumenstingl@googlemail.com,
	linux-pci@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] PCI: meson: Fix potential use-after-free after PHY provider removal
Date: Thu, 10 Dec 2026 20:49:02 +0800
Message-ID: <20261210124902.180353-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179682738418.82809.5399257347063075684.b4-reply@b4>
References: <20261118-324f82bd41-pci-meson-0@mail.sdu.edu.cn> <179682738418.82809.5399257347063075684.b4-reply@b4>
Content-Type: text/plain; charset="us-ascii"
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
X-HM-Tid: 0aa26000041f03a1kunm10c03edd936e5
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCSR0fVk9JTEhLHx1MQ0IYQlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=GLMmx74EAWk13y9VbtUS/nRERtPBNFWDsq10b2SjqkZ9DSeinLEOpZtVkNsTCXm91Jci4pWIxfh6PHymxHoDtNrcJnGO5cbutmIhUuxJ4296a1p0Sn7VLI6opbS3ofBXMgFkjcIcdIwD4+6rn0RbphuOFltv0RKihis66VZpums=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=Pe3HCvv0kFcuJq5xSEecm51jUWzJpx8GeS6WYRXvtb0=;
	h=date:mime-version:subject:message-id:from;

Hi Mani,

Thanks for the review. I'll drop this patch. I haven't established
that the supplier can go away while the PCIe controller is still
bound with fw_devlink in effect.

Thanks,
Guangshuo
