Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869307;
	b=pkxugnlQAx2n25HpdzYXH4V84cABaYUWmPpqWVArzk9G8g0nlMHClBFtwJhZhoaUx360
	 dkrrcxWjruE/k9OCbZ0rYYnYRb8mlsPvCv+GnvZlqs9XqLzELr017GuvubOHRSvEOIPzJ
	 CAvVis4CUYKmkySRnVYEL5Gb8NeyggZXoNm7IHE6avtmrZoiXoJasireTmKAkxfUFrceC
	 iuMzWuKatvxpLJkzPKTuOLH+UoyeWfq+R+I+S//yAIy+1NZ1tSMmFnt0TbhSFQVJgv4gs
	 zpRfo1K1IPMhSj7POzl+sYGT3a6HVDzNA7eyoqHZs0ThKPoz/fJKIoNqAUdfJAo7URA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869307;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mGCRF/8k55GjXu3A8oBV9CF4AEFbsCcmBpyca0G4G3k=;
	b=vDyNyEZlblh6pIEdex+eFvcSWfvaVcVdT4ZQQ1R53t6F1J+yYtaAMHZdBRUH/EDf769z
	 eLzE9jz28ga7wBZFqvqvkKZFFueJa+EAyHDdlUAfJjkkRcv4Z40ucsndx5NhnaRw/+W3v
	 YSs4FMCQfI+Ab5lcBhlYDj2uoAFhQgclDK/Mme353aCR9/iKE/ifvXRGbvO39CcxwE9zK
	 Y4k3am9wm3psdTec/yjgGmVtn8VwFucjxBOndur0yqDHOneuxtMfKT3YdDAGXTlNc91ji
	 KBGeBuu1bFIT3qF8T2A2Ti+E6Kf3QXJjs617kF0Ytj3Oskaj2FMy4ip0dJ6MosWad+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cYZFiUVT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3F67606A31A
	for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 02:21:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cYZFiUVT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E00C01F0092B;
	Thu, 10 Dec 2026 02:21:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796869307;
	bh=mGCRF/8k55GjXu3A8oBV9CF4AEFbsCcmBpyca0G4G3k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cYZFiUVTXmc9xBtGi6nZoD8oSbz54nmiXdpaiLogLwn96ss4ANxg/w2DBKI9h6zsq
	 Ecuoxv9UoK2GzvfeqJy5230xSty3kyhUmjIiRx0230R7MM9Gd3qwSwRXWC+k6I9it8
	 AXEotmSmV57YAuTaKuYgIGmdcbsZAftM9dNb64NNVr7uE8h3Ckcsma2ElJMQgp1NOE
	 h8z7b3nxdgOao/sF0+nTSs+Pps/fBtRIEYyTqPVS+JGEuzUqcnVA5ZYncNC+dVCa/P
	 S2Ll8w4gR9hzKcF8ehvPQLI5TGetTBbVowK5rIhdh6qmmMUBGz+0v1N8KFtXCHap01
	 qLPhPKDWyzwAA==
Message-ID: <sashiko-outbox-259988@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] PCI: meson: Remove dangerous MPS configuration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hans Zhang" <18255117159@163.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261210021300.1804221-1-18255117159@163.com>
References: <20261210021300.1804221-1-18255117159@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 02:21:46 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("PCI: meson: Remove dangerous MPS configuration"): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210021300.1804=
221-1-18255117159@163.com
