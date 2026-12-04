Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350459;
	b=NV6YtdaUxq3kew/eTVuaqcBkkw3Vyfb483picg229e6yj08GTFXetx7k8kOxvUIXVhVX
	 ml+F7s4MhzYJfJsCdlmR9QJuv1/9RX5yXurulis1BICsCKQUsMKhjgGPpTqoe/cs80XPP
	 8xZlbYI892+iVlnhy2cY/3A/knDcKAWgYqNitWdBZoINJ5u2JSQHoqkbsXlhyTpYj4J22
	 GsTAFMWa0vSuRacKGuvgHI4Ygzi3lbgFjlcReQPJo+zEg5d48IlSY5ATo9FZTPOvpa3ye
	 pnvGjv6rlJcrsXuwW7A23M63VtwIo+rKmgJhf+Qw97dy4ECNG46lQqbGhJU3UuZ+D5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350459;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2MyD+s8pxg38EE3mOvgmtLojnSnij2Gc2ZYBWWkxZ5I=;
	b=sSBxQtPiy48ESqDGmfhOXyQZItKHb27B0URCsZvBp2LRBMnu+yhJ2+7hD5uzoHaq3WUv
	 nMnIlqUd4nYv4+00H1HchRMPebMSWdD7gW8n0YZyvRqx9IeeMSoRaU8AP6TRNDmTwE1o7
	 uKVCKQUs9iZXF1ZVbTEizE60slfTgK1Z+x8FcmVWVNHf49Rw8JEerbG+0sIe4CsFNNSpA
	 PBJ4BHfWtTIctNXdVjj6NqPn4SCZc3yK4JTNFF5QWpfZvsalVKnBpBxEQ2pRRtP9esr3X
	 Mc94h+uxFxMbOSKz+6TK31o2ykRP6sxHFHz5ZAxDrylHxVOmjn6nm/sJs12oC/9REPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b="fuh/cgvY";
	arc=none smtp.remote-ip=203.205.221.221
Received: from out203-205-221-221.mail.qq.com (out203-205-221-221.mail.qq.com [203.205.221.221])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DED0E606A333;
	Fri,  4 Dec 2026 02:14:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DED0E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=fuh/cgvY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1796350449;
	bh=2MyD+s8pxg38EE3mOvgmtLojnSnij2Gc2ZYBWWkxZ5I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fuh/cgvYt3WRU6za4IlzixuX7jNXiVhohLV9sXGIlSepK77snYwpRAM4/VOBn1Dur
	 3jjgubgAlqG3NtlPz5fgGXait8CdbUIGAge4C5V0KeHbIT4FQAfMuRTClF/UjM99fu
	 kEEqOzyQ42iaCBHR7pU1LcHLkL9ua/iSEXfeVXlI=
Received: from localhost.localdomain ([107.173.101.132])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id 3831C655; Fri, 04 Dec 2026 10:14:03 +0800
X-QQ-mid: xmsmtpt1796350443tipq869h9
Message-ID: <tencent_244240C50457B73D6BD4DCD9C2269E33A808@qq.com>
X-QQ-XMAILINFO: Mi+38GKm5OhVyhcLIydVEE/a1JkMYgMYpXSomW5Jqe9+NXtHOJyKugTwSBXxZr
	 VMOoY2P6EdxMu95xzty5wAIEXMFBfaZL8K2oQTqX7YEQKGHejjbJ6EXGEMg+OH6tiuQks+H9dCy+
	 VRD00K9iPJb0AEomeEdo4DXV74QQXA7ZL5YfK2/gUYxuOL9ytfAcRdqW9A7sd+GhJJ0H5d4iTtX4
	 g29CM0bfWI4fiDqeUxECAZCQrYIDCTJRGHhWz/T86295nhnaKIoXbeExaMqTeJA33zjYDO2CBIND
	 zgdXeaa1HB/0/5O3eHa2aqgclrK5tB3AGege+XqgAh+2CuovpiAaGQ6pyY02Hty1wzmpiT8lJLgW
	 CYBbIA0KjMm8sdZayePB0EgqVLEONyPpxaMtWf5atDujp1Q6dJvA3Did/C5fjm6WQjvq5gkx0dMx
	 oAgtMvW5rtlZ+BzvNnAWrdXBaEgaQmO87yTNzSDDfFHx5S1OI97BjhG1QSqXsAqgb8I5pA6xcxIx
	 OfNs8bF9igXoXQFjHMtMDm5j1fDcjz5ZmWHwyVQnO63iNV2FX6zBsfSkpgzUwCcnuS9mGyNEMUvb
	 VDqPZwavkc+PR3WzT+ixYzOnrupzv+FU2+71mGd0Q0zSowcrCyJeTgADOHunbdm9wHOSxrg/MloE
	 vTCXTy+bAJPXwLPc2kw9wUaiDMriZtQx3hViknAKKu8WvZhs2uUGLNJ0DJh98SIQZhpUuuJ/ZzC0
	 2tsAo/tjQSc03vd8AOI9KP2RjDv5pMsh4XQavUxgNBQC4NkOAX/TV2+zCkp4UItI4N7vTqSGJR9B
	 aitNCBR85kegnRXQVH1jr33Z+0HPipmEm9VfGpro3XVK7rySmM5YOKjGEdEbeoWzVUG+r4Ge0J/h
	 ITE1pBO86KSKp+bKHwK+6jvaUitNO0sVeKKDxjdSXfbW5uILjl/SD/Sgwo+apSFYaVLfiaVybIoN
	 QbC8Nac2paSEoRQoJ8vgWW6Cl7nie79IDFhN4eQ9kr5LsgpYE6J311NpkXw7+8
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
From: "Ziyou Wang (Lenovo)" <ziyou.dev@foxmail.com>
To: lukas@wunner.de
Cc: helgaas@kernel.org,
	bhelgaas@google.com,
	sathyanarayanan.kuppuswamy@linux.intel.com,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] PCI/DPC: Increase recovery timeout to 60 seconds
Date: Fri,  4 Dec 2026 10:14:02 +0800
X-OQ-MSGID: <20261204021402.2360805-1-ziyou.dev@foxmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <tencent_BA4D887B4358C473171507488D60E3F66205@qq.com>
References: <tencent_BA4D887B4358C473171507488D60E3F66205@qq.com>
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

Hi Bjorn, Lukas,

Gentle ping on this patch.  It's been two weeks since I replied to
Lukas' question about the ACS Violation in the log.  Happy to provide
more details or rework the patch if needed.

This fixes a DPC recovery failure on devices that need a few seconds
to become config-ready again, and is marked for stable.

Thanks,
Ziyou

