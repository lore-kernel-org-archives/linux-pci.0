Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834880;
	b=M898kSAxmYAZBnk2lxx2toL2ZN/WUbR5Pdb3fnAEnNBj5KDWr6etFEmkDpeXpd6o5z1Z
	 XUDs7NficHT/+iSzex73DFHH+wFUNARSdazmw+lJHvDLAaAhMhPRDeP9TGc314ujJZdKQ
	 P6j4Mw4hQ8F2fjUanPzhgXdV67BlPdh8AaDJpeY9XjPch+rTyOjATtaatB+1Hd3tY1WcU
	 ukadJaaDwN7Sz+uPnIyFAbkLKege/cBL5qhDKLQu3chXpD+zjW3RmNNg737vg1dEsqbsJ
	 a0WAf5KW7YmvJEPw+BBrF8imvuyK2AJz6LdPoy+dYzfNdVG3Yno5Hv5DC72jZT/H2qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834880;
	h=Received:MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:
	 From:To:Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=2ZfUdg8o6sDPrraDM8ZirLZISQPKVQeoqtbGuUvoVYo=;
	b=5etuPlJUOkU8lRNpCO7+JjW9UJhcU55N8fGj7g2HIdbMuh0AaNrHoY3C2PQcbRwu3jDH
	 +MnJufdKGGZiFcCO4GaDG2NiIKxj21LXQTVJWAKxQXTQmVaHfVerw01JchvKF+xZOEQ8F
	 A1TMJ71BdTIQ6HuB/xthbJzublY8x2/zqAwf60dEe2Vb56mqn+6KtnkEBs4xnvMRIfKwC
	 18vghUiltpzLZaeDy78LaRK37tjdXobeXOYikH2eRK5E0+mBa1zMN2BtAl9U/PhJJXwn+
	 +sztvuMftXntn1yjcWmg20FbEpOCtC+qIthp+fjma6s6WwW6X7sADMuC1E0QMbDKtvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 883AB606A32D
	for <linux-pci@vger.kernel.org>; Wed,  9 Dec 2026 16:48:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 362F61F00936;
	Wed,  9 Dec 2026 16:47:56 +0000 (UTC)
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
Subject: Re: [PATCH] PCI: apple: Release port IRQs and domains on driver
 detach
From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: maz@kernel.org, lpieralisi@kernel.org, kwilczynski@kernel.org, 
 mani@kernel.org, bhelgaas@google.com, robh@kernel.org, 
 linux-pci@vger.kernel.org
In-Reply-To: <20261126-a35bb25eb5-u39-0@mail.sdu.edu.cn>
References: <20261126-a35bb25eb5-u39-0@mail.sdu.edu.cn>
Date: Wed, 09 Dec 2026 22:17:53 +0530
Message-Id: <179683487356.82809.10675823562420878768.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=556;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=t31bpl0DMelw3sHkVcTF5a7I8RAJG2nhHX6+0/C6a24=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrGYY8ca7MmSF/bjdnEs/pUWM+vV8/BFbsuD3lr
 NlHmG2pcaeJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCaxmGPAAKCRBVnxHm/pHO
 9aF8B/470UyaQOUktOZbGaqQgnWihy3IL4frrKN7mq3PLPzz10jZ2mITU1f4h+CM5r1Y9l0Va8B
 Zq8Af3ZVUJhj4s2J5+qrtGOd5V8liUK7g/rDULQHMG58D1tXShs/7JsmOia92EEHs2hAbI7iZTJ
 t5wC/dWxi1rmjegKxmFYPKo3Cdjgmg0ucolNKcuEYKmOCQJo5U3wF3ZEByHW5xiq7fF3NkhQxTM
 aUBNrwDNpKwnF3xEDKT5nSnlx5CLIqSUZx2HUSPwSaeZG0zQJAd8Ien/Vwkp6S32W6Pa9Vt1Bie
 oYLFK7/eK4bB9ArVsLsfIRreV7+KhvNM+M5tM6cDU7zs6Kbs
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008

On 2026-11-26 16:28 +0800, Guangshuo Li wrote:
> The port handlers and interrupt domains remain registered after their
> controller storage is freed on probe failure or module unload. Make the
> link IRQ requests and domain teardown device-managed, and stop the PCI
> bus before releasing the ports and their shared MSI parent.
> 
> This issue was found by our static analysis tool under development.
> 

https://git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git/commit/?h=controller/apple&id=352567057850fed58b5a430fa119ee20641cf5a2

- Mani


